// Loaded as a file rather than Remark42's inline snippet, so the CSP needs no 'unsafe-inline'.
(function () {
  var root = document.getElementById("remark42");
  var dark = window.matchMedia("(prefers-color-scheme: dark)");
  var theme = function () {
    return dark.matches ? "dark" : "light";
  };

  window.remark_config = {
    host: root.dataset.host,
    site_id: root.dataset.siteId,
    url: root.dataset.url,
    theme: theme(),
    components: ["embed"],
  };

  var script = document.createElement("script");
  script.type = "module";
  script.src = root.dataset.host + "/web/embed.mjs";
  document.head.appendChild(script);

  // Follow the system appearance, like the rest of the page.
  dark.addEventListener("change", function () {
    if (window.REMARK42 && window.REMARK42.changeTheme) {
      window.REMARK42.changeTheme(theme());
    }
  });
})();
