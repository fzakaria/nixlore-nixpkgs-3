From: "reanimus" <reanimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] roon-server: disable DynamicUser
Date: Wed, 07 Aug 2019 19:38:04 +0000
Message-ID: <66291.rc311728344@nixpkgs.nixlore.dev>
In-Reply-To: <66291.rc311726391@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev> <66291.rc311726391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291#discussion_r311728344
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -340,6 +340,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      roon-server = 316;

I'm curious: what scenario would specifically require a fixed predefined UID/GID for everyone if nix can just assign one? o:
