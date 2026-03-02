plugin {
    id = "dev.yann.git-browser",
    name = "Git Browser",
    apiVersion = "2.2",
    author = "Yann Rapaport"
}

action {
    id = "open",
    name = "Git: Open in Fork",
    apply = function(context)
        local folder = tostring(context.activePane.model.folder)
        martax.execute("/opt/homebrew/bin/fork", {"open", folder})
    end
}
