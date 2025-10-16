sap.ui.define(["sap/ui/core/mvc/Controller", "sap/ui/table/library"], (Controller, tableLib) => {
    "use strict";

    const { SelectionMode } = tableLib;

    return Controller.extend("ui5v2freestyle.controller.Start", {
        onInit() {},

        onInitSmartTable(event) {
            event.getSource().getTable().setSelectionMode(SelectionMode.None);
        },
    });
});
