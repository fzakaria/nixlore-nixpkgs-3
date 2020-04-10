From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memtest86-efi: 8.2 -> 8.3
Date: Fri, 10 Apr 2020 04:16:00 +0000
Message-ID: <84875.rc406594917@nixpkgs.nixlore.dev>
In-Reply-To: <84875.rc406593305@nixpkgs.nixlore.dev>
References: <84875@nixpkgs.nixlore.dev> <84875.rc406593305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84875#discussion_r406594917
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86-efi/default.nix b/pkgs/tools/misc/memtest86-efi/default.nix
> @@ -2,10 +2,10 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "memtest86-efi";
> -  version = "8.2";
> +  version = "8.3";
>  
>    src = fetchzip {
> -    # TODO: The latest version of memtest86 is actually 8.2, but the
> +    # TODO: The latest version of memtest86 is actually 8.3, but the

Good suggestion!
