From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasper: delete from nixpkgs.
Date: Tue, 17 Mar 2020 08:09:27 +0000
Message-ID: <82564.rc393502632@nixpkgs.nixlore.dev>
In-Reply-To: <82564.rc392577783@nixpkgs.nixlore.dev>
References: <82564@nixpkgs.nixlore.dev> <82564.rc392577783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82564#discussion_r393502632
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -128622,10 +128622,9 @@ self: {
> [...]
>       }) {GraphicsMagick = null; inherit (pkgs) bzip2; freetype2 = null; 
> -         inherit (pkgs) jasper; inherit (pkgs) lcms; 
> -         inherit (pkgs) libjpeg; inherit (pkgs) libpng; 
> -         inherit (pkgs) libxml2; tiff = null; wmflite = null; 
> -         inherit (pkgs) zlib;};
> +         jasper = null; inherit (pkgs) lcms; inherit (pkgs) libjpeg; 
> +         inherit (pkgs) libpng; inherit (pkgs) libxml2; tiff = null; 
> +         wmflite = null; inherit (pkgs) zlib;};

Removed the haskell-packages.nix change. Can easily put it back if preferred.
