# Div-reuse Extension For Quarto

`div-reuse` is a Quarto extension applying the concept of "code reuse" to the content of a Markdown fenced div.

## Installation

```bash
quarto add mcanouil/quarto-div-reuse@1.5.3
```

This will install the extension under the `_extensions` subdirectory.

If you're using version control, you will want to check in this directory.

## Turning the extension off

Set `enabled: false` under `extensions.div-reuse` in the front matter of a page.
The extension then leaves every div on that page as it is.

```yaml
extensions:
  div-reuse:
    enabled: false
```

## Documentation

The full documentation lives at <https://m.canouil.dev/quarto-div-reuse/>: the reuse attributes, the three transforms, variable substitution, the reuse limit, and every one of them rendered.

[`example.qmd`](example.qmd) is a short, standalone starting point you can copy, rendered to every supported format and attached to each release.

## Licence

[MIT](https://github.com/mcanouil/quarto-div-reuse?tab=MIT-1-ov-file#readme).
