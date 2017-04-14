From: "tholzschuh" <tholzschuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: fix packaging errors
Date: Fri, 14 Apr 2017 15:28:23 +0000
Message-ID: <24896.rc111589239@nixpkgs.nixlore.dev>
In-Reply-To: <24896.rc111573881@nixpkgs.nixlore.dev>
References: <24896@nixpkgs.nixlore.dev> <24896.rc111573881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24896#discussion_r111589239
X-GitHub-Login: tholzschuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/core/lxqt-panel/default.nix b/pkgs/desktops/lxqt/core/lxqt-panel/default.nix
> @@ -49,6 +49,13 @@ stdenv.mkDerivation rec {
>      lxmenu-data
>    ];
>  
> +  patches = [
> +    (fetchurl {

sorry I'm relatively new to nix and I don't really know whether it should be like this or whether I should use fetchPatch. I just took them from master, @romildo wrote the fix..
