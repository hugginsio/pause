// Resume provides a method for creating a styled résumé document based on provided configuration and subsequent content.
#let resume(
  author: "",
  font-headers: "Libertinus Serif",
  font-body: "Libertinus Serif",
  font-size-heading: 21pt,
  font-size-header: 12pt,
  font-size-body: 11pt,
  font-weight-heading: "semibold",
  font-weight-header: "medium",
  font-weight-body: "regular",

  body,
) = {
  set document(author: author, title: author)
  set text(
    font: font-body,
    size: font-size-body,
    weight: font-weight-body,
    ligatures: false, // Recommended for ATS compatibility
  )

  set page(
    margin: (0.5in),
    paper: "us-letter"
  )

  show heading: set text(
    font: font-headers,
    size: font-size-header,
    weight: font-weight-heading
  )

  // Document header (author)
  show heading.where(level: 1): it => [
    #set text(
      size: font-size-heading,
      weight: font-weight-heading,
    )
    #pad(
      bottom: -1pt,
      it.body
    )
  ]

  show heading.where(level: 2): it => [
    #pad(top: 1pt, bottom: -9pt, it.body)
    #line(length: 100%, stroke: 1pt)
  ]

  show link: underline

  // Start of document
  [= #(author)]

  // Subsequent content
  body
}

// List-alphabetical renders an alphabetically sorted comma-seperated list.
#let list-alphabetical(title: str, ..skillz) = {
  let all = skillz.pos().sorted().join(", ")

  [*#title*: #all;]
}
