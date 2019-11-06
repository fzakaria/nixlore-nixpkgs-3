From: "gjabell" <gjabell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/vimPlugins: add plugins + update
Date: Wed, 06 Nov 2019 09:19:26 +0000
Message-ID: <72241.rc342987585@nixpkgs.nixlore.dev>
In-Reply-To: <72241.rc341812976@nixpkgs.nixlore.dev>
References: <72241@nixpkgs.nixlore.dev> <72241.rc341812976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72241#discussion_r342987585
X-GitHub-Login: gjabell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -91,6 +91,18 @@ self: super: {
>      };
>    };
>  
> +  # do not auto-update this one, as the name clashes with calendar-vim

@timokau Just pushed changes to `update.py` to add alias support; see the first commit in the PR. Also reupdated plugins in the update commit, and moved `vim-docbk-snippets` from `overrides.nix` into `vim-plugin-names` since it works with the alias support :)
