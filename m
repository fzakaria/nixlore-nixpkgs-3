From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.coc-prettier: Add override
Date: Wed, 20 Nov 2019 19:20:34 +0000
Message-ID: <72506.rc348698366@nixpkgs.nixlore.dev>
In-Reply-To: <72506.patch.347479b6e0a2@nixpkgs.nixlore.dev>
References: <72506@nixpkgs.nixlore.dev> <72506.patch.347479b6e0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72506#discussion_r348698366
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -10,6 +10,7 @@
>  , languagetool
>  , Cocoa, CoreFoundation, CoreServices
>  , buildVimPluginFrom2Nix
> +, nodePackages

This change should be squashed with the entry that uses it change
