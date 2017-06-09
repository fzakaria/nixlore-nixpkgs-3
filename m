From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Fri, 09 Jun 2017 14:38:58 +0000
Message-ID: <26021.rc121142706@nixpkgs.nixlore.dev>
In-Reply-To: <26021.patch.f4a2351b2b8f@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.patch.f4a2351b2b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r121142706
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdbm/default.nix b/pkgs/development/libraries/gdbm/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, lib, fetchurl }:

For just one use of `lib`, it's more idiomatic to just do `stdenv.lib`.
