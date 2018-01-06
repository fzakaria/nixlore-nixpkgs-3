From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 3.9.6 -> 3.10.0
Date: Sat, 06 Jan 2018 03:45:28 +0000
Message-ID: <33435.rc160016621@nixpkgs.nixlore.dev>
In-Reply-To: <33435.patch.029a8c642aac@nixpkgs.nixlore.dev>
References: <33435@nixpkgs.nixlore.dev> <33435.patch.029a8c642aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33435#discussion_r160016621
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    # Don't search in non-Nix locations such as /usr, but do search in our libc.
> -  patches = [ ./search-path-3.9.patch ]
> +  patches = [ ./search-path-3.10.patch ]

No need to rename or change the patch.
