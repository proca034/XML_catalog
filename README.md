# Product Catalog Viewer

This project is a very basic investigation into XML and XSLT. It contains basic table displaying the contents of the XML elements, a dropdown of all categories found, and a counter for the number of products in the catalog.

## Files

- `index.html` – Main HTML file that loads XML and XSL
- `products.xml` – Product data
- `catalog.xsl` – XSLT stylesheet

## How to Run

You need a local server to avoid browser CORS issues.

1. Open a terminal in the project folder
2. Run:

```bash
# Python 3
python -m http.server 8000
```

3. Open your browser at: http://localhost:8000/index.html

4. The page will fetch products.xml and catalog.xsl and display the catalog

## Author
Adam Prock
Published 20/11/2025