From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: add floats
Date: Tue, 03 Jul 2018 20:44:55 +0000
Message-ID: <42938.rc199944799@nixpkgs.nixlore.dev>
In-Reply-To: <42938.patch.dc72e8ac0614@nixpkgs.nixlore.dev>
References: <42938@nixpkgs.nixlore.dev> <42938.patch.dc72e8ac0614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42938#discussion_r199944799
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -177,13 +177,14 @@ rec {
>  
>    # PLIST handling
>    toPlist = {}: v: let

Guess it's a bit late, but I kind of disagree with the casing plist is an acronym. It should be `toPLIST` and `toPropertyList` IMHO.
