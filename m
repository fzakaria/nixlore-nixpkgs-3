From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feynman: init at 0.5.92
Date: Tue, 29 Dec 2026 13:50:20 +0000
Message-ID: <593648.rc5086561510@nixpkgs.nixlore.dev>
In-Reply-To: <593648.patch.a3d6e530b920@nixpkgs.nixlore.dev>
References: <593648@nixpkgs.nixlore.dev> <593648.patch.a3d6e530b920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593648#discussion_r5086561510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229135020.m04-qaFsoLE4WA00FgKF5AXWYKzwYpycpVsHbSlJup0@z>

> diff --git a/pkgs/by-name/fe/feynman/package.nix b/pkgs/by-name/fe/feynman/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  ripgrep,
> +  fd,
> +  libxcb,
> +}:
> +
> +buildNpmPackage (finalAttrs: {
> +  pname = "feynman";
> +  version = "0.5.74";

0.5.92 is out
