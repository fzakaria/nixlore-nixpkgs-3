From: "ZappD0S" <ZappD0S@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feynman: init at 0.5.92
Date: Wed, 30 Dec 2026 15:10:40 +0000
Message-ID: <593648.rc5099669259@nixpkgs.nixlore.dev>
In-Reply-To: <593648.rc5086561510@nixpkgs.nixlore.dev>
References: <593648@nixpkgs.nixlore.dev> <593648.rc5086561510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593648#discussion_r5099669259
X-GitHub-Login: ZappD0S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I've update to the latest version.
