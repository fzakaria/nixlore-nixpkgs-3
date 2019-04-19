From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-outdated: init at unstable-2019-04-13
Date: Fri, 19 Apr 2019 18:55:06 +0000
Message-ID: <59893.rc277064805@nixpkgs.nixlore.dev>
In-Reply-To: <59893.patch.67d03fec53e1@nixpkgs.nixlore.dev>
References: <59893@nixpkgs.nixlore.dev> <59893.patch.67d03fec53e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59893#discussion_r277064805
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-outdated/default.nix b/pkgs/tools/package-management/cargo-outdated/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkgconfig, openssl, darwin }:
> +
> +with rustPlatform;
> +
> +buildRustPackage rec {
> +  name = "cargo-outdated";

```suggestion
  pname = "cargo-outdated";
```
