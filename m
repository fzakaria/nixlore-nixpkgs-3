From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tensorman: init at 0.1.0
Date: Wed, 20 Nov 2019 21:29:06 +0000
Message-ID: <73452.rc348753985@nixpkgs.nixlore.dev>
In-Reply-To: <73452.patch.f751b3cddbc1@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev> <73452.patch.f751b3cddbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452#discussion_r348753985
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
> @@ -0,0 +1,24 @@
> +{ pkgconfig, stdenv, rustPlatform, rustc, cargo, docker, openssl, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "tensorman-${version}";

```suggestion
  pname = "tensorman";
```
