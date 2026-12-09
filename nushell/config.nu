use std *

#plugin use query

use scripts/chech_g3sb_log.nu *

const carapace_cache = ($nu.cache-dir | path join "carapace.nu")
mkdir ($nu.cache-dir)
carapace _carapace nushell | save --force $carapace_cache
source $carapace_cache

$env.config = {
    show_banner: false

    edit_mode: "vi"

    completions: {
        external: {
            enable: true
            max_results: 100
            completer: {|place|
                carapace $place.0 nushell ...$place | from json
            }
        }
    }

    ls: {
            use_ls_colors: true
            clickable_links: false
        }
}

zoxide init nushell | save -f ($nu.default-config-dir | path join "zoxide.nu")
source ($nu.default-config-dir | path join "zoxide.nu")

# atuin init nu | save -f ($nu.default-config-dir | path join "atuin.nu")
# source ($nu.default-config-dir | path join "atuin.nu")
source atuin.nu

alias nerdctl = lima nerdctl
