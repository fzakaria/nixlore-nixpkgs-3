From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bun: build from source
Date: Tue, 08 Dec 2026 08:05:26 +0000
Message-ID: <555390.rc4837687240@nixpkgs.nixlore.dev>
In-Reply-To: <555390.rc4837630704@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.rc4837630704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4837687240
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208080526.3f9Nql4ZQ19--caCE7S4aNVDxes-vGW9Z7lIkHp0EoA@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,495 @@
> [...]
> +    nodeModulesHashes
> +    revision
> +    version
> +    ;
> +
> +  inherit (stdenv) buildPlatform hostPlatform;
> +  inherit (hostPlatform) isDarwin isLinux isMusl;
> +  isCross = buildPlatform != hostPlatform;

Nevermind, not on `master` yet.
