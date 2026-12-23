From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Wed, 23 Dec 2026 00:17:41 +0000
Message-ID: <604293.rc5025816302@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014155667@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014155667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5025816302
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223001741.Db8BJar2yLsp1RMuVwBfb0UZbpxf_IL38mWuA2r-6v4@z>

> diff --git a/nixos/modules/services/games/pumpkin.nix b/nixos/modules/services/games/pumpkin.nix
> @@ -43,6 +43,7 @@ in
>    meta.maintainers = with lib.maintainers; [
>      DerGrumpf
>      jk
> +    mael-queau

Leave it out or do a separate commit
