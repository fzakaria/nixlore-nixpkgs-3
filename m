From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added option and description for nix store auto-optimisation.
Date: Tue, 21 Mar 2017 12:00:10 +0000
Message-ID: <24134.rc107136202@nixpkgs.nixlore.dev>
In-Reply-To: <24134.rc107135587@nixpkgs.nixlore.dev>
References: <24134@nixpkgs.nixlore.dev> <24134.rc107135587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24134#discussion_r107136202
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -46,6 +46,7 @@ let
>          binary-caches = ${toString cfg.binaryCaches}
>          trusted-binary-caches = ${toString cfg.trustedBinaryCaches}
>          binary-cache-public-keys = ${toString cfg.binaryCachePublicKeys}
> +        auto-optimise-store = ${toString cfg.autoOptimiseStore}

Already fixed in c808801937ec73e7df2e1cf671ecaecb04431eeb.
