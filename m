From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Homogenize abc-verifier, dwm, osmctools homepages
Date: Mon, 24 Apr 2017 10:09:36 +0000
Message-ID: <25164.rc112909402@nixpkgs.nixlore.dev>
In-Reply-To: <25164.patch.bebb14ebad22@nixpkgs.nixlore.dev>
References: <25164@nixpkgs.nixlore.dev> <25164.patch.bebb14ebad22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25164#discussion_r112909402
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmctools/default.nix b/pkgs/applications/misc/osmctools/default.nix
> @@ -37,10 +37,10 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Command line tools for transforming Open Street Map files";
> -    homepage = ''
> -      http://wiki.openstreetmap.org/wiki/Osmconvert
> +    homepage = [
> +      https://wiki.openstreetmap.org/wiki/Osmconvert
>        https://wiki.openstreetmap.org/wiki/Osmfilter
> -    '';
> +    ];

Are lists supported here?
