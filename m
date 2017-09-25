From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-plugins: add install hooks
Date: Mon, 25 Sep 2017 19:53:36 +0000
Message-ID: <29773.rc140880237@nixpkgs.nixlore.dev>
In-Reply-To: <29773.patch.67a42ae2a126@nixpkgs.nixlore.dev>
References: <29773@nixpkgs.nixlore.dev> <29773.patch.67a42ae2a126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29773#discussion_r140880237
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -16,7 +16,7 @@ in
>  
>  # TL;DR
>  # Add your plugin to ./vim-plugin-names
> -# Regenerate via `nix-shell -p vimPlugins.pluginnames2nix --command "vim-plugin-names-to-nix"`
> +# Regenerate via `NIX_PATH=nixpkgs=/path/to/your/local/fork nix-shell -p vimPlugins.pluginnames2nix --command "vim-plugin-names-to-nix"`

I think `nix-shell -I nixpkgs=/path/to/nixpkgs ...` also works
