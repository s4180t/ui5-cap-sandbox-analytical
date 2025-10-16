const cds = require("@sap/cds");

cds.on("bootstrap", (app) => {
    cds.cov2ap.before = (req, res, next) => {
        if (req.path.includes("$metadata")) {
            res.set({
                "Cache-Control": "no-cache, no-store, must-revalidate, private",
                Pragma: "no-cache",
                Expires: "-1",
                ETag: null,
                "Last-Modified": null,
            });
        }
        next();
    };
});

module.exports = cds.server;
