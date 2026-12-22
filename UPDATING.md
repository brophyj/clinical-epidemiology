# Updating the book

The steps are the same as for Knowledge Synthesis. Only the folder names differ.

**1. Edit** the chapter `.qmd` files in RStudio (open `clinical_epi.Rproj`).

**2. Render** (Terminal, in `clinical_epi/`)

```
quarto render
```

**3. Save the source to GitHub**, always with the changed `_freeze/` files

```
git add -A
git commit -m "Describe the change"
git push
```

**4. Copy the book into the website**

```
rsync -a --delete _book/ ~/Documents/CV1/brophyj.github.io/clinical-epidemiology/
```

**5. Render and push the website**

```
cd ~/Documents/CV1/brophyj.github.io
quarto render
git add -A
git commit -m "Update clinical epidemiology book"
git push
```

**6. Publish to brophyj.com**

```
bash ~/Documents/CV1/sync_to_netlify.sh
```

## A new citable version

1. Change the version number in `CITATION.cff`, `.zenodo.json` and `index.qmd` (How to cite this book).
2. Do steps 2 to 6.
3. On GitHub choose Releases, Draft a new release, and create a tag such as `v2027.1`.
