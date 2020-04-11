From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: pin to 12.x by default
Date: Sat, 11 Apr 2020 12:28:29 +0000
Message-ID: <79753.rc407058167@nixpkgs.nixlore.dev>
In-Reply-To: <79753.patch.a2ffd564681a@nixpkgs.nixlore.dev>
References: <79753@nixpkgs.nixlore.dev> <79753.patch.a2ffd564681a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79753#discussion_r407058167
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4677,7 +4677,7 @@ in
>  
>    nixnote2 = libsForQt5.callPackage ../applications/misc/nixnote2 { };
>  
> -  nodejs = hiPrio nodejs-10_x;
> +  nodejs = hiPrio nodejs-12_x;

:+1: I would like this, too. Perhaps also update `nodejs-slim`?
