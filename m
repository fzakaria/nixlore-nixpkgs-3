From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notational-fzf-vim: patch plugin to fix missing runtime dependency
Date: Sat, 22 Feb 2020 20:22:51 +0000
Message-ID: <80657.rc382939010@nixpkgs.nixlore.dev>
In-Reply-To: <80657.patch.976aa974354a@nixpkgs.nixlore.dev>
References: <80657@nixpkgs.nixlore.dev> <80657.patch.976aa974354a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80657#discussion_r382939010
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -28,6 +28,10 @@
>  
>  # vCoolor dependency
>  , gnome3
> +
> +# notational-fzf-vim dependencies
> +, pypy3

does is specifically need pypy3? and not python3? I would find this unlikely as pypy is not a mainstream interpreter
