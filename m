From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transcribe: 8.40 -> 8.72
Date: Wed, 14 Nov 2018 22:41:53 +0000
Message-ID: <50337.rc233649567@nixpkgs.nixlore.dev>
In-Reply-To: <50337.patch.3262551f98b3@nixpkgs.nixlore.dev>
References: <50337@nixpkgs.nixlore.dev> <50337.patch.3262551f98b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50337#discussion_r233649567
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/transcribe/default.nix b/pkgs/applications/audio/transcribe/default.nix
> @@ -1,33 +1,31 @@
> [...]
> -  version = "8.40";
> +  version = "8.72";
>  
>    src = if stdenv.hostPlatform.system == "i686-linux" then
>      fetchzip {
> -      url = "https://www.seventhstring.com/xscribe/downlinux32_old/xscsetup.tar.gz";
> -      sha256 = "1ngidmj9zz8bmv754s5xfsjv7v6xr03vck4kigzq4bpc9b1fdhjq";
> +      url = "https://www.seventhstring.com/xscribe/downlinux32/xscsetup.tar.gz";

is this a stable url?
