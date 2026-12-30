From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Wed, 30 Dec 2026 14:57:58 +0000
Message-ID: <604293.rc5099515932@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014181972@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014181972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5099515932
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230145758.mbuh5ht9z-sHhW3O-DqLZ2PCz7imf3vJqA0CSONrU2A@z>

> diff --git a/nixos/tests/pumpkin.nix b/nixos/tests/pumpkin.nix
> @@ -42,5 +42,6 @@ in
>    meta.maintainers = with lib.maintainers; [
>      DerGrumpf
>      jk
> +    mael-queau

I would like you to add yourself when you really change something, else your always pinged when something changes and since you did nothing to it.
