From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpod: drop pygobject2
Date: Thu, 12 Dec 2019 12:04:10 +0000
Message-ID: <75555.rc357108502@nixpkgs.nixlore.dev>
In-Reply-To: <75555.rc357104414@nixpkgs.nixlore.dev>
References: <75555@nixpkgs.nixlore.dev> <75555.rc357104414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75555#discussion_r357108502
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -1,18 +1,20 @@
> [...]
>    libxml2, sqlite, zlib, sg3_utils, gdk-pixbuf, taglib,
> -  libimobiledevice, python3Packages, mutagen,
> +  libimobiledevice, mutagen,
>    monoSupport ? false, mono, gtk-sharp-2_0
>  }:
>  
> -let
> -  inherit (python3Packages) python pygobject2;

Oh, I didn't even notice this. And pygobject2 did support python3.
