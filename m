From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whipper: replace morituri
Date: Fri, 14 Sep 2018 17:56:47 +0000
Message-ID: <46609.rc217794281@nixpkgs.nixlore.dev>
In-Reply-To: <46609.patch.a74b4cf6ace5@nixpkgs.nixlore.dev>
References: <46609@nixpkgs.nixlore.dev> <46609.patch.a74b4cf6ace5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46609#discussion_r217794281
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3613,7 +3615,7 @@ with pkgs;
>  
>    mmv = callPackage ../tools/misc/mmv { };
>  
> -  morituri = callPackage ../applications/audio/morituri { };
> +  whipper = callPackage ../applications/audio/whipper { };

I think `whipper` should be placed further down the list to maintain the "pseudo-alphabetic" ordering of the file.
