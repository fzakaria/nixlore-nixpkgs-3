From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 12:31:23 +0000
Message-ID: <16654.rc101024191@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.fb6d13c01aa2@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.fb6d13c01aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r101024191
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -113,7 +113,7 @@
>    ./security/prey.nix
>    ./security/rngd.nix
>    ./security/rtkit.nix
> -  ./security/setuid-wrappers.nix
> +  ./security/wrappers

The generic style of this file is to mention` /default.nix` explicitly
