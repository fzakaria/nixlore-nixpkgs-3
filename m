From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lean4: bundle external kernels
Date: Fri, 27 Nov 2026 14:24:11 +0000
Message-ID: <591796.rc4720518754@nixpkgs.nixlore.dev>
In-Reply-To: <591796.r6089579918@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev> <591796.r6089579918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796#discussion_r4720518754
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127142411.tbUXsnTOGqFAOy3-61Umt-NCwdF_0vnv_ne2Gwj458k@z>

> diff --git a/pkgs/by-name/na/nanoda/package.nix b/pkgs/by-name/na/nanoda/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "nanoda";

There already is a nanoda (`nanoda-lib`) introduced in https://github.com/NixOS/nixpkgs/pull/592248.
