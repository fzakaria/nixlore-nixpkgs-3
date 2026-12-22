From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 15:55:29 +0000
Message-ID: <604293.rc5019933413@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014155667@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014155667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5019933413
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222155529.L9uG9YI0dtT3k1PJgISZ8ZnjVG_RSgFKBoh6eBMAaGQ@z>

> diff --git a/nixos/modules/services/games/pumpkin.nix b/nixos/modules/services/games/pumpkin.nix
> @@ -43,6 +43,7 @@ in
>    meta.maintainers = with lib.maintainers; [
>      DerGrumpf
>      jk
> +    mael-queau

I apologize if I was getting ahead of myself or should have mentioned it earlier, but I am actually also in the process of working on the module in order to add missing Pumpkin options, and adapt the existing ones to make it all up-to-date. I can remove myself from the list and make that addition once I open that PR though, if you'd prefer that.
