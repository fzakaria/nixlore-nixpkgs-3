From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Aarch64 (ARM64) support
Date: Wed, 25 Jan 2017 10:33:57 +0000
Message-ID: <22117.rc97750492@nixpkgs.nixlore.dev>
In-Reply-To: <22117.patch.2bfd83ab6d6d@nixpkgs.nixlore.dev>
References: <22117@nixpkgs.nixlore.dev> <22117.patch.2bfd83ab6d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22117#discussion_r97750492
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/platforms.nix b/pkgs/top-level/platforms.nix
> @@ -443,12 +443,54 @@ rec {
> [...]
> +      arch = "armv8-a";
> +    };
> +  };
> +
> +  selectPlatformBySystem = system: {
> +      "i686-linux" = pc32;
> +      "x86_64-linux" = pc64;
> +      "armv5tel-linux" = sheevaplug;

nice cleanup! (not actionable)
