From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sat, 12 May 2018 23:17:44 +0000
Message-ID: <33686.rc187785322@nixpkgs.nixlore.dev>
In-Reply-To: <33686.rc187233571@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.rc187233571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r187785322
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -7,6 +7,64 @@
>  with lib;
>  
>  let
> +  concat = lib.foldr (a: b: a+b) "";

Yes! When I wrote the initial implementation I wasn't as used to the intricacies of writing nix codes and the lib stuff, couldn't find a `concat` implementation at the time :).
