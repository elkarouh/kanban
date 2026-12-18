# Kanban -- columns of cards, both dragged

**Try it:** https://elkarouh.github.io/kanban/ (the whole app in one HTML file, nothing to install)

![The board](screenshots/board.png)

A kanban board to work with. A column is dragged by its title and blended between the board as it is
and the board with the column at each other place, snapping within 20 pixels. A card goes to the
nearest place of any column, floating under the mouse with its ghost left behind, or onto the bin,
where it is gone.

A press that does not move is a click. A card clicked, or a column's title, opens it in the editor: a
card's title, labels, note, due date and checklist, or a column's title and the most cards it should
hold (its count turns red, and the column pink, past it). "+ Add a card" adds one to its column and
opens it to be named; "+ Add a column" does the same for a column. Each throw is asked first.

The board is kept in a `.db` file: **Load...**, **Save** and **Save as...** in the top bar, and a tab
for each board open.

![A card dragged into Done](screenshots/kanban.png)

## Written in Adascript

The app is written in [Adascript](https://github.com/elkarouh/ADASCRIPT), a language that transpiles
to Nim and Python. The same three files build a native server that draws the page and answers each
click through [htmx](https://htmx.org), or, as here, a single page with no server, the model running
in the browser.

| File | What it knows |
|---|---|
| `kanban_model.ady` | the columns, their cards and the one picked (`Kanban_ST`); `column_moves`, `card_moves`, the edits (`card_added`, `card_edited`, `card_thrown`, `column_added`, `column_edited`, `column_thrown`), and the `Kanban_Page` the page works on |
| `kanban_view.ady` | the places of the columns, cards, bin and add buttons, drawn in the order of the columns' names (the one held last, so that two orders blend), what each can be dragged into, and the clicks it is given |
| `kanban_controller.ady` | the page and its editor, with `app()`; its tests ask the page what a browser would |
| `index.html` | the built app in one file (`make single-file`), served by GitHub Pages |

The drags are declared, not programmed:

    a column    drags.between([board] + column_moves(board, column)).snap_radius(20.0)
    a card      drags.closest_of([drags.closest(card_moves(board, card)).floating(True),
                                  drags.onto(["bin"], [card_thrown(board, card)])])

### Building it

The build needs the Adascript transpiler and standard library checked out beside this repository, as
`../ADASCRIPT`, with Nim 2.2 and the `karax` and `db_connector` packages.

```
make server-app   # builds the server and the script, starts it and opens http://127.0.0.1:8849/
make test         # the model, the view, the page and the requests, no server
make no-server    # the same page with no server: builds the scripts and opens index.html
make single-file  # kanban.html: one file, the board and what was done to it
```

## Credits

The dragging follows the `kanban` demo of [Dragology](https://github.com/declarative-dragging/dragology),
declarative dragging, here made into a board to work with.

## Licence

MIT, see [LICENSE](LICENSE).
