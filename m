From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navi: init 2.1.1
Date: Fri, 13 Mar 2020 23:02:42 +0000
Message-ID: <82476.rc392521521@nixpkgs.nixlore.dev>
In-Reply-To: <82476.patch.7d6b0f4cfe18@nixpkgs.nixlore.dev>
References: <82476@nixpkgs.nixlore.dev> <82476.patch.7d6b0f4cfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82476#discussion_r392521521
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navi/default.nix b/pkgs/applications/misc/navi/default.nix
> @@ -0,0 +1,36 @@
> +{ rustPlatform, fetchFromGitHub, stdenv, fzf, makeWrapper, ... }:
> +
> +rustPlatform.buildRustPackage rec {
> +
> +  name = "navi-${version}";
> +
> +  version = "2.0.8";

```nix
rustPlatform.buildRustPackage rec {
    pname = "navi";
    version = "2.0.8";
```
