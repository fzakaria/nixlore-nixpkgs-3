From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: fix build
Date: Sat, 05 Oct 2019 12:16:33 +0000
Message-ID: <70455.rc331744827@nixpkgs.nixlore.dev>
In-Reply-To: <70455.patch.fd41a333d806@nixpkgs.nixlore.dev>
References: <70455@nixpkgs.nixlore.dev> <70455.patch.fd41a333d806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70455#discussion_r331744827
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, cmake, pkgconfig, libevent, openssl}:
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, libevent, openssl, fetchpatch }:

```suggestion
{ stdenv, fetchFromGitHub, cmake, pkgconfig, libevent, openssl }:
```
