require 'json'

module Jekyll
  class StudiesGenerator < Generator
    safe true
    priority :high

    def generate(site)
      # Get configuration from _config.yml (with defaults)
      config = site.config['studies'] || {}

      # Defaults if nothing found in _config.yml
      json_filename = config['json'] || 'related_studies.json'
      output_dir = config['output_dir'] || 'studies'
      layout_name = config['layout'] || 'study'

      # Build full path to the JSON file
      json_path = File.join(site.source, '_data', json_filename)

      # Check if JSON file exists
      unless File.exist?(json_path)
        Jekyll.logger.warn "Studies Generator:", "JSON file not found at #{json_path}"
        return
      end

      # Parse JSON
      begin
        json_data = JSON.parse(File.read(json_path, encoding: 'UTF-8'))
      rescue JSON::ParseError => e
        Jekyll.logger.error "Studies Generator:", "Failed to parse JSON: #{e.message}"
        return
      end

      # Extract the Studies Array of Data
      studies_array = json_data['studies'] || []

      # Warns if the JSON file is empty
      if studies_array.empty?
        Jekyll.logger.warn "Studies Generator:", "No studies found in JSON file"
        return
      end

      # Create an empty array to store the data about each page
      study_pages = []

      # First pass: create metadata for all studies
      studies_array.each_with_index do |study_data, index|
        # Checks if there is a study title, if not, we skip to the next study
        if study_data['study_title'].nil? || study_data['study_title'].empty?
          Jekyll.logger.warn "Studies Generator:", "Study at index #{index} missing 'study_title'"
          next
        end

        # Create a URL slug for the study title
        slug = generate_slug(index)

        # Gather metadata for the index page to display
        study_metadata = {
          'slug' => slug,
          'title' => study_data['study_title'],
          'study_logo_url' => study_data['study_logo_url'],
          'url' => "/#{output_dir}/#{slug}/",
          'short_title' => study_data['short_title']
        }

        # Add this metadata to be displayed on the index page for all the studies
        study_pages << study_metadata
      end

      # Second pass: create pages with navigation data
      studies_array.each_with_index do |study_data, index|
        # Skip if study title is missing (same as first pass)
        if study_data['study_title'].nil? || study_data['study_title'].empty?
          next
        end

        # Create a URL slug for the study title
        slug = generate_slug(index)

        # Calculate next and previous study indices
        prev_index = index > 0 ? index - 1 : nil
        next_index = index < studies_array.length - 1 ? index + 1 : nil

        # Get previous and next study metadata
        previous_study = prev_index ? study_pages[prev_index] : nil
        next_study = next_index ? study_pages[next_index] : nil

        # Create a new page for each study
        page = StudyPage.new(
          site,
          site.source,
          output_dir,
          slug,
          study_data,
          layout_name,
          previous_study,
          next_study
        )
        site.pages << page
      end

      # Store study pages data for access in templates
      site.data['study_pages'] = study_pages

      Jekyll.logger.info "Studies Generator:", "Generated #{study_pages.length} study pages"
    end

    # Create the URL slug as study1, study2, etc...
    private

    def generate_slug(index)
      "study#{index + 1}"
    end
  end

  # Individual study page class
  class StudyPage < Page
    def initialize(site, base, output_dir, slug, study_data, layout_name, previous_study, next_study)
      @site = site
      @base = base
      @dir = output_dir
      @name = "#{slug}.html"

      process(@name)
      read_yaml(File.join(base, '_layouts'), "#{layout_name}.html")

      # Map JSON fields to Page Data for template access
      self.data['title'] = study_data['study_title']
      self.data['domain'] = study_data['domain'] if study_data['domain']
      self.data['short_title'] = study_data['short_title'] if study_data['short_title']
      self.data['study_logo_url'] = study_data['study_logo_url'] if study_data['study_logo_url']
      self.data['banner_image_url'] = study_data['banner_image_url'] if study_data['banner_image_url']
      self.data['lead_researcher'] = study_data['lead_researcher'] if study_data['lead_researcher']
      self.data['funders'] = study_data['funders'] if study_data['funders']
      self.data['partners'] = study_data['partners'] if study_data['partners']
      self.data['background'] = study_data['background'] if study_data['background']
      self.data['aim'] = study_data['aim'] if study_data['aim']
      self.data['study_design'] = study_data['study_design'] if study_data['study_design']
      self.data['study_dates'] = study_data['study_dates'] if study_data['study_dates']
      self.data['video'] = study_data['video'] if study_data['video']
      self.data['publications'] = study_data['publications'] if study_data['publications']

      # Store entire study object for flexible template access
      self.data['study'] = study_data
      self.data['layout'] = layout_name

      # Add navigation data for next/previous study links
      self.data['previous_study'] = previous_study if previous_study
      self.data['next_study'] = next_study if next_study
    end
  end
end
