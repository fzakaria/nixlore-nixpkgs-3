From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Tue, 17 Feb 2026 11:38:02 +0000
Message-ID: <473285.rc2816589190@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2816589190
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260217113802.iEndYr4kg11-bLoC-uUTlIXirQE07FPF_CSjOA0GCeI@z>

> diff --git a/pkgs/by-name/je/jelu/package.nix b/pkgs/by-name/je/jelu/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  makeWrapper,
> +  jre_headless,
> +  nixosTests,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

Can we make this use `stdenvNoCC`?
