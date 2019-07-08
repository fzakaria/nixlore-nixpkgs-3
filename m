From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: fix drm and vulkan support
Date: Mon, 08 Jul 2019 23:38:46 +0000
Message-ID: <64442.rc301343092@nixpkgs.nixlore.dev>
In-Reply-To: <64442.patch.0023984140e6@nixpkgs.nixlore.dev>
References: <64442@nixpkgs.nixlore.dev> <64442.patch.0023984140e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64442#discussion_r301343092
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libplacebo";
> +  version = "1.18.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "haasn";

This is a mirror.
Probably should use https://code.videolan.org/videolan/libplacebo
