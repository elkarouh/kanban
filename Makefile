# kanban: Dragology's kanban board: columns reordered, cards moved between them.
# The targets (app, test, no-server, dist, clean) are the stdlib's htmx_app.mk.

# The ADASCRIPT checkout beside this repository, or beside ADY_HTMX when this is its KANBAN/ submodule
# (make ADASCRIPT=/path/to/ADASCRIPT for another).
ADASCRIPT ?= $(abspath $(firstword $(wildcard $(CURDIR)/../ADASCRIPT $(CURDIR)/../../ADASCRIPT) $(CURDIR)/../ADASCRIPT))
APP    := kanban
TESTED := kanban_model.ady kanban_view.ady kanban_controller.ady
PORT   ?= 8849
SCRIPT := drag_app
DOCUMENT := yes                # the reader edits the model: New, Load and Save of it, a .db
DOCUMENT_VIEWS := /picked /naming   # opening a popup or the label names: no unsaved mark
include $(ADASCRIPT)/STDLIB/htmx_app.mk
