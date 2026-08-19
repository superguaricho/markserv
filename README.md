# markserv.el

`markserv.el` is an Emacs package that provides real-time Markdown preview directly in your browser. 

It is an adaptation of the original `livedown.el` package, modified specifically to integrate seamlessly with the [markserv](https://github.com/markserv/markserv) local server. Unlike other previewers, `markserv` features **native MathJax support** (rendering LaTeX syntax enclosed in `$` and `$$`) and applies GitHub-like styling out of the box.

## Dependencies

For this package to work, it is **strictly required** to have the `markserv` command-line tool installed on your system.

You can install it globally via `pnpm` or `npm`:

```bash
pnpm install -g markserv
# or
npm install -g markserv
```

*(Note: Make sure your global `pnpm` or `npm` binary directory is in your `$PATH` so Emacs can find the `markserv` executable).*

## Installation and Setup

Make sure the `markserv.el` file is in your `load-path` (for instance, inside `~/.emacs.d/site-lisp/markserv/`).

Then, require and configure it in your init file (`init.el` or `.emacs`). A standard example using `use-package` would be:

```elisp
(use-package markserv
  :load-path "~/.emacs.d/site-lisp/markserv/"
  :commands (markserv-preview markserv-kill)
  ;; Optional: Bind the preview function to a keybinding
  :bind ("C-c m p" . markserv-preview))
```

If you install this from MELPA (once available), you can simply omit the `:load-path` directive.

## Available Commands

- **`M-x markserv-preview`**: Starts the `markserv` server for the current Markdown file and automatically opens a tab in your default browser for real-time previewing.
- **`M-x markserv-kill`**: Forcefully kills the background `markserv` processes initiated by Emacs. This is highly recommended to free up the HTTP and LiveReload ports (8030 and 8031 by default) when you no longer need the preview.

## Customization

You can tweak the default behavior by modifying the following variables:

- `markserv-port`: The main HTTP port where the server will run (default is `8030`).
- `markserv-open`: If set to `t` (true), it will automatically open the browser when previewing (default is `t`).
- `markserv-browser`: Allows you to specify an alternative browser executable instead of your system's default.
- `markserv-autostart`: If set to `t`, Emacs will automatically start the preview whenever you open a file in `markdown-mode`.
