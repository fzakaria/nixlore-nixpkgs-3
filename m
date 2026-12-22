From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monero: tighten the sandbox
Date: Tue, 22 Dec 2026 14:51:08 +0000
Message-ID: <596832.rc5019023631@nixpkgs.nixlore.dev>
In-Reply-To: <596832.patch.cb6fa34d1e64@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.patch.cb6fa34d1e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5019023631
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222145108.dudJIGOsU_dSN-yopTsC8bp5DFgS-vJYMhmbhl289gc@z>

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -267,6 +289,25 @@ in
>          '';
>        };
>  
> +      randomxFullMem =

This change is unrelated to hardening. Let's dove this in another PR.
