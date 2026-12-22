From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 08:43:23 +0000
Message-ID: <604293.rc5014155667@nixpkgs.nixlore.dev>
In-Reply-To: <604293.patch.732b68bed30b@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.patch.732b68bed30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5014155667
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222084323.fg2zWYrsDZ05SaHmVAgdPMR_6fR4-dug-SUrmL7KQ3k@z>

> diff --git a/nixos/modules/services/games/pumpkin.nix b/nixos/modules/services/games/pumpkin.nix
> @@ -43,6 +43,7 @@ in
>    meta.maintainers = with lib.maintainers; [
>      DerGrumpf
>      jk
> +    mael-queau

You changed nothing in the Module. Either way this should be a seperate commit
