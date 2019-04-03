From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update wine{unstable,staging,mono,winetricks}
Date: Wed, 03 Apr 2019 01:50:05 +0000
Message-ID: <58506.rc271554736@nixpkgs.nixlore.dev>
In-Reply-To: <58506.patch.b4850a93717a@nixpkgs.nixlore.dev>
References: <58506@nixpkgs.nixlore.dev> <58506.patch.b4850a93717a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58506#discussion_r271554736
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
> @@ -31,33 +31,33 @@ in rec {
> [...]
>  
>    unstable = fetchurl rec {
>      # NOTE: Don't forget to change the SHA256 for staging as well.
> -    version = "4.2";
> +    version = "4.4";
>      url = "https://dl.winehq.org/wine/source/4.x/wine-${version}.tar.xz";
> -    sha256 = "1ysvq2jyvh7r27iwpsrlrwzj672jnrihry91bx3m3fysz3sl3ld1";
> +    sha256 = "1c072a2d56x43alv9pvahasfrdb8k0y0f540xpzjjhqb9g7hjfnv";

```suggestion
    sha256 = "1dy1v27cw9vp2xnr8y4bdcvvw5ivcgpk2375jgn536csbwaxgwjz";
```
