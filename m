From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 23:03:26 +0000
Message-ID: <598757.rc4833350916@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.0f830e55b0b1@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.0f830e55b0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4833350916
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207230326.TxUrTvOfiSdIN9w9GEc3ptHhJkkIT4YShAN6Pbvly0w@z>

> diff --git a/pkgs/by-name/li/libdivide/package.nix b/pkgs/by-name/li/libdivide/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  pkgs,
> +  clangStdenv,
> +  cmake,
> +}:
> +
> +clangStdenv.mkDerivation rec {

```suggestion
clangStdenv.mkDerivation (finalAttrs: {
```
