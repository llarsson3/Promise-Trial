# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "promise-trial"
  spec.version       = "0.1.0"
  spec.authors       = ["Leyla Larrson"]
  spec.email         = ["20207534+ZaffronSteam@users.noreply.github.com"]

  spec.summary       = "Theme for PROMISE Trial website."
  spec.homepage      = "TODO: Put your gem's website or public repo URL here."
  spec.license       = "MIT"

  spec.files         = `git ls-files -z`.split("\x0").select { |f| f.match(%r!^(assets|_data|_layouts|_includes|_sass|LICENSE|README|_config\.yml)!i) }

  spec.add_runtime_dependency "jekyll", "~> 4.4.1"
end
