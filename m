From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neopg: 0.0.4 -> 0.0.6
Date: Sun, 21 Apr 2019 09:02:59 +0000
Message-ID: <59942.rc277159998@nixpkgs.nixlore.dev>
In-Reply-To: <59942.patch.81176f43146d@nixpkgs.nixlore.dev>
References: <59942@nixpkgs.nixlore.dev> <59942.patch.81176f43146d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59942#discussion_r277159998
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/neopg/default.nix b/pkgs/tools/security/neopg/default.nix
> @@ -12,13 +12,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "neopg-${version}";
> -  version = "0.0.4";
> +  version = "0.0.5.2018-11-10";

Version number should be something like `0.0.5pre2018-11-10` or similar, to work properly with [the version comparison algorithm](https://nixos.org/nix/manual/#ssec-version-comparisons) when `0.0.5` will actually be out.
