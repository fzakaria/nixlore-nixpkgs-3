From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:56:33 +0000
Message-ID: <598757.rc4826344898@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.f4a98762b06a@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.f4a98762b06a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826344898
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207135633.ItcW75wK5HopBWIoc8HtwNqrrh4sfsCzfabtMSuJ908@z>

> diff --git a/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
> @@ -12,48 +12,24 @@
>    cmake,
>    clang,
>    python3Packages,
> -  fetchpatch,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {

Package continues to require surgery. This time largely in the testing code I overlooked during the 7.2.4 upgrade.
