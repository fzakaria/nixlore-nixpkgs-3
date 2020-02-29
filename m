From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: Patch config.nix.in to reference host platform binaries
Date: Sat, 29 Feb 2020 00:04:06 +0000
Message-ID: <81317.rc385975566@nixpkgs.nixlore.dev>
In-Reply-To: <81317.rc385907137@nixpkgs.nixlore.dev>
References: <81317@nixpkgs.nixlore.dev> <81317.rc385907137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81317#discussion_r385975566
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -74,7 +75,18 @@ common =
>            ''}
>          '' else ''
>            configureFlagsArray+=(BDW_GC_LIBS="-lgc -lgccpp")

OK. I wasn't sure if that was the case. Other OSS projects have different views on such things.
