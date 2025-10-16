sap.ui.define(["sap/ui/core/mvc/Controller", "sap/ui/table/library"], function (Controller, tableLib) {
    "use strict";

    const { SelectionMode } = tableLib;

    return Controller.extend("ui5v2171.controller.Start", {
        onInit: function () {},
        onInitSmartTable(event) {
            event.getSource().getTable().setSelectionMode(SelectionMode.None);
        },
    });
});
