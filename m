From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Mon, 05 Oct 2026 02:49:37 +0000
Message-ID: <432526.rc4180393359@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4180393359
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005024937.6PVKcfqA70XijvJdkqRfDi9eFtWMlMBf1fjuuJyIYf4@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  gz-cmake,
> +  gz-utils,
> +  gz-math,
> +  lib,
> +  libuuid,
> +  nix-update-script,
> +  pkg-config,
> +  python3,

nitpick: use `python3Minimal` if possible.
