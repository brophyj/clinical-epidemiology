# Updating the book

How to change the text, add material, publish it on brophyj.com, and make a new citable version.

## Where things are

| Folder on my Mac | What it is |
|---|---|
| `~/Documents/mcgill/clinical_epi` | **The book.** The only place to edit |
| `~/Documents/CV1/brophyj.github.io` | The source of my website. It holds a copy of the finished book in `clinical-epidemiology/`. Never edit that copy |
| `~/Documents/CV1/CV_quarto` | The published copy of the website. Filled by `sync_to_netlify.sh`, never edited |
| `~/Documents/mcgill/epi_book ` | The 2021 originals. An archive, not used any more |

## A. Every update, small or large

**1. Edit.** Open `clinical_epi.Rproj` in RStudio, then the chapter (`.qmd`). Click **Render** to look at the chapter while you work.

**2. Render the whole book.** Terminal tab in RStudio:

```
quarto render
```

Only the chapters that changed are run again. The result is in `_book/`. Open `_book/index.html` to check it.

**3. Save to GitHub.** In the RStudio Git tab, tick all the files, then Commit and Push (see section D). Always include the changed files in `_freeze/`, since they hold the saved results.

**4. Copy the book into the website, and render the website.** Terminal tab:

```
rsync -a --delete ~/Documents/mcgill/clinical_epi/_book/ ~/Documents/CV1/brophyj.github.io/clinical-epidemiology/
cd ~/Documents/CV1/brophyj.github.io
quarto render
git add -A
git commit -m "Update clinical epidemiology book"
git push
```

The slashes at the end of the two folders in the first line matter.

**5. Publish to brophyj.com.** Terminal tab:

```
bash ~/Documents/CV1/sync_to_netlify.sh
```

## B. Adding material

### A section in an existing chapter

- Give it a heading with a label, for example `## Interaction {#sec-meas-interaction}`. Begin the label with the prefix that the chapter already uses.
- Give each code chunk a label that is not used elsewhere, for example `#| label: fig-meas-interaction`.
- Refer to it with `@sec-...`, `@fig-...` or `@tbl-...`, never "Chapter 4" or "the figure below".
- Add a learning objective or a key point if the section deserves one.

| Chapter | Prefix | Chapter | Prefix |
|---|---|---|---|
| 1 | `intro` | 6 | `design` |
| 2 | `soft` | 7 | `causal` |
| 3 | `vis` | 8 | `confounding` |
| 4 | `meas` | 9 | `selection` |
| 5 | `infer` | 10 | `mis` |

### References, data, images and packages

- **Reference.** Add the BibTeX entry to `references.bib` with a doi, and cite it with `[@key]`.
- **Data file.** Put it in `data/` and read it with `read.csv("data/file.csv")`. It is added to the zip for readers by itself.
- **Image.** Put it in `images/`. Use only images that are mine or free to reuse, and credit them in the caption. A graph made with `ggplot2` avoids the question.
- **Material from others.** Add a line to the table in `LICENSE.md`.
- **New R package.** Load it at the start of the chapter, and add it to the `install.packages()` list in chapter 2.

### A new chapter

1. Copy the first 40 lines of a finished chapter as a model. Save the new file as `11-short-name.qmd`, with the title `# Title {#sec-label}`. The file must be in the main folder and its name must begin with two digits, so that its R script is made.
2. Add the file under the right part in `_quarto.yml`, in `book: chapters:`.
3. Add a line to the two lists of chapters, in `index.qmd` (How this book is organised) and in `01-introduction.qmd` (Outline).
4. If the topic is in the box "Topics that are not covered in detail" in chapter 1, remove it there. Change "ten chapters" where it appears in `index.qmd`, `01-introduction.qmd` and `README.md`, and "10 chapters" in the website's `projects.qmd`.
5. Do section A.

Chapter numbers come from the order in `_quarto.yml`, not from the file names. Avoid renaming files that are online, because links to them from other sites would break.

### Check before publishing

- `quarto render` ends without an error, and without a warning such as "Unable to resolve crossref".
- Every number in the text agrees with the output.
- Look at the new pages in `_book/`, figures included.

## C. A new citable version (DOI)

Not for every edit. Once a year, or after a substantial change.

1. Change the version number, for example `2026.1` to `2027.1`, in `CITATION.cff` (also `date-released`), in `.zenodo.json`, and in `index.qmd` (How to cite this book).
2. Do section A.
3. On GitHub, open <https://github.com/brophyj/clinical-epidemiology/releases/new>. In the **Tag** box type `v2027.1` and choose **Create new tag**. Add a title and one line on what changed, then **Publish release**.
4. Zenodo makes the new DOI within a few minutes.

The DOI in the book, `10.5281/zenodo.25545586`, stands for all versions and always leads to the latest. It never needs to be changed.

## D. Git in RStudio, with the mouse

**Once only.** Tools, Global Options, Git/SVN, tick "Enable version control interface for RStudio projects". The box for the Git executable should show a path, such as `/usr/bin/git`. Restart RStudio.

**Each time**

1. File, Open Project, and choose `clinical_epi.Rproj`. The **Git** tab is in the upper right pane, beside Environment and History. It appears only when a project is open.
2. The tab lists the changed files. Click one, press Cmd + A to select all, and tick one box under **Staged**.
3. Click **Commit**. A window shows the changes, removed lines in red and new lines in green. Write a short message, and click **Commit**.
4. Click **Push** (green arrow up).

| In the terminal | In RStudio |
|---|---|
| `git status` | The list in the Git tab |
| `git add -A` | Tick the boxes under Staged |
| `git commit -m "message"` | Commit, write the message, Commit |
| `git push` | Push |
| `git pull` | Pull |
| `git log` | History (clock) |

The same works for the website, with `brophyj.github.io.Rproj`. A render of the website changes many files, so there the terminal is often quicker. `rsync`, `quarto render` and `sync_to_netlify.sh` are not Git commands and are typed in the Terminal tab.

## If something goes wrong

- **An old result is still shown.** `quarto render --cache-refresh` runs everything again. This needs all the packages of the book.
- **"there is no package called ..."** Install it. The list is in chapter 2.
- **Push is refused because the remote has changes.** Pull first, then push.
- **Go back to the last committed version of a file.** In the Git tab, right-click the file and choose Revert. The changes are lost.
