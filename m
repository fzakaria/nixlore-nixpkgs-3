From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add some Guile packages
Date: Tue, 29 Dec 2020 04:21:53 +0000
Message-ID: <79650.rc549562760@nixpkgs.nixlore.dev>
In-Reply-To: <79650.patch.309f191d23c2@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev> <79650.patch.309f191d23c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650#discussion_r549562760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-bytestructures/default.nix b/pkgs/development/guile-modules/guile-bytestructures/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, guile }:

```suggestion
{ stdenv, fetchFromGitHub, autoreconfHook, pkg-config, guile }:
```
