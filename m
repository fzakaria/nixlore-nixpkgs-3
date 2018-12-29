From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] argtable: init at 2.13
Date: Sat, 29 Dec 2018 16:13:24 +0000
Message-ID: <53007.rc244499865@nixpkgs.nixlore.dev>
In-Reply-To: <53007.patch.63a0e0105441@nixpkgs.nixlore.dev>
References: <53007@nixpkgs.nixlore.dev> <53007.patch.63a0e0105441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53007#discussion_r244499865
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/argtable2/default.nix b/pkgs/tools/misc/argtable2/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "argtable-${version}";
> +  version = "2.13";
> +
> +  src = fetchurl {
> +    url = http://prdownloads.sourceforge.net/argtable/argtable2-13.tar.gz;

mirror://sourceforge/argtable/argtable2-13.tar.gz
