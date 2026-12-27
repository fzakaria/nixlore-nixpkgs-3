From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] djv: 3.1.1 -> 3.8.0, dependencies update, add VuiMuich to maintainers
Date: Sun, 27 Dec 2026 16:38:11 +0000
Message-ID: <604187.rc5067343341@nixpkgs.nixlore.dev>
In-Reply-To: <604187.patch.2d3d4f21d59c@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev> <604187.patch.2d3d4f21d59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187#discussion_r5067343341
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227163811.XxCMVj0zxOw8VBb6aWzmqQU9dpy1OPMQ-9bLLFjqh9o@z>

> diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
> @@ -49,44 +46,28 @@
> [...]
> -
>    nativeBuildInputs = [
>      cmake
>      pkg-config
>    ];
>  
>    buildInputs = [
> +    sdl3

Keep the list ordered.
