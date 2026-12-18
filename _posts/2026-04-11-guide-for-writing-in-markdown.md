---
title: "Guide for Writing Posts"
permalink: "markdownguide"
description: "This is a brief 50 character description of the post. This is a brief 50 character description of the post. This is a brief 50 character description of the post."
category: updates
---

## 00. Post Metadata
When writing a post, always give the title starting with the date of the post in YYYY-MM-DD followed by the title, all separated by dahses then with an .md extension for (markdown)
Give it frontmatter (metadata) by putting three dashes at the very top of the page.  
Some frontmatter that you must include:
- **title** which is the name of the post and what will be displayed in the top of the tab of this webpage
- **permalink** this will tell the website what the URL should be for this post, make it easy to access so if other people are copying a link you send them, it will be easy to see.
- **coverimage** this is the URL for the image used as a cover. It should be 3:2 in dimension.
- **description** if you don't have an image, this will display instead. Try and keep it to 50 characters.


## 01. Headings
# Heading Level 1
## Heading 2
### Heading 3
#### Heading 4 etc.  
they are formatted with # and would like like this in text:

```
# Heading Level 1
## Heading 2
### Heading 3
#### Heading 4 etc.  
```

## 02. Formatting Text  
To end a line and have spaces, end the line with two spaces then start a new line like so  
See?  
This is how you **bold text** or like __this__.
Italicize text like *so* or _so_.
To do both, use three asterisks/underscores like ***so*** or ___so___.  
To create blockquotes, put a side arrow at the start of each line like so
> blockquotes
>
> cool right? Add an extra line underneath it too.

And this is what it looks like in markdown:
```
This is how you **bold text** or like __this__.
Italicize text like *so* or _so_.
To do both, use three asterisks/underscores like ***so*** or ___so___.  
To create blockquotes, put a side arrow at the start of each line like so
> blockquotes
>
> cool right? Add an extra line underneath it too.
```

## 03. Lists  

To create a list, simply number it with numbers or dashes, pluses, or asterisks:
1. like This
2. and this
3. and this  

or like so:
- Hey Ladies
- Hey Fellas
- and all the people who call themselves players

To nest a list, simply indent it like so:
- move in
- now move out
  - breathe in
  - breathe out
    Add four spaces to add a paragraph within a list but...
- ...to preserve list continuity  


## 04. Horizontal Rules  

To create a horizontal rule, use three asterisks, dashes, or underscores...  

***

or  

---  

## 05. Links
easy... now, to create links [enclose the linked text in square brackets](https://duckduckgo.com "Search Engine") and include the link in round parenthesis  
Alternatively, if you enclose a link within a greater than and less than symbol, it will automatically become a link itself <https://duckduckgo.com>  

## 06. Images
To add an image, you need an exclamation mark with the alt text in square brackets, then the url in round parenthesis
```
![Alternative Text](assets/images/logo.png)  
```  
which will look like this  
![Alternative Text](assets/images/logo.png)  
The image will display on a new line and be centred.  

If you want to have a section with text on one side and an image on the other, use **this template**. Change the text inside the <p> tags and image source in the '' quote marks. Make sure to leave the absolute_url bit completely alone, just the stuff inside the ''.

```
<section class="content-section">
  <div class="content-wrapper">
    <div class="text-content">
      <p>
      Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat.
      Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat.
      </p>
    </div>
    <div class="image-content">
        <img src="{{ '/assets/images/heroImage.jpg' | absolute_url }}" alt="Description">
    </div>
  </div>
</section>
```

It will look like this:

<section class="content-section">
  <div class="content-wrapper">
    <div class="text-content">
      <p>
      Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos. <br><br>
      Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.
      </p>
    </div>
    <div class="image-content">
        <img src="{{ '/assets/images/heroImage.jpg' | absolute_url }}" alt="Description">
    </div>
  </div>
</section>



Note that each time you place a new section, the image will alternate from left to right automatically..  

And if you want a gallery, copy the following code into your document:
```
<div class="post-gallery">

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">An image</div>
  </div>

</div>
```

The things you will need to edit for the gallery are:
 - the **href=** which will be the path for your images
 - the **img src=** which will be the same path as for **href=**
 - the **image-description** which is written as *an image* here but you can change it to whatever title you want.  

 It will display like this:
 <div class="post-gallery">

   <div class="post-gallery-item">
     <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
       <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
     </a>
     <div class="post-image-description">An image</div>
   </div>

 </div>

And if you copy and paste ***more*** divs, you can have a much larger gallery!  
```
<div class="post-gallery">

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">An image</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">Another image</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">And another one</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">You tell 'em kwai jung</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">No more big government</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">Another image</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">Another</div>
  </div>

</div>
```

which will look like this:
<div class="post-gallery">

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">An image</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">Another image</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">And another one</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">You tell 'em kwai jung</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">No more big government</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">Another image</div>
  </div>

  <div class="post-gallery-item">
    <a target="_blank" href="{{'assets/images/heroImage.jpg' | absolute_url }}">
      <img src="{{'assets/images/heroImage.jpg' | absolute_url }}">
    </a>
    <div class="post-image-description">Another</div>
  </div>

</div>  

And finally, to embed videos like this:  
<div class="post-iFrame-Container">
<iframe title="x" width="500" height="281" src="https://www.youtube.com/embed/XWyH1YhO9dY?si=AztvVOFwNuQf0_XV" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen=""></iframe>
</div>

and the code looks like this:
```
<div class="post-iFrame-Container">
  <iframe title="x" width="500" height="281" src="https://www.youtube.com/embed/XWyH1YhO9dY?si=AztvVOFwNuQf0_XV" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen=""></iframe>
</div>
```
Change the ***src=*** to the link of your video/website
