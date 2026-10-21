From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-awk: init at 0-unstable-2026-12-28
Date: Wed, 21 Oct 2026 02:55:26 +0000
Message-ID: <575781.rc4332561214@nixpkgs.nixlore.dev>
In-Reply-To: <575781.rc4332348340@nixpkgs.nixlore.dev>
References: <575781@nixpkgs.nixlore.dev> <575781.rc4332348340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575781#discussion_r4332561214
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021025526.HhYR7uQLyKwZIX45pquskEILOK6kO8JkKrfx1e0efXM@z>

> diff --git a/pkgs/by-name/uu/uutils-awk/package.nix b/pkgs/by-name/uu/uutils-awk/package.nix
> @@ -0,0 +1,49 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +
> +  # buildInputs

Removed.
