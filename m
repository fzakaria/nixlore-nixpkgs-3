From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Fri, 10 Apr 2020 06:00:26 +0000
Message-ID: <84160.rc406615551@nixpkgs.nixlore.dev>
In-Reply-To: <84160.r391279510@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev> <84160.r391279510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#discussion_r406615551
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libQuotient/default.nix b/pkgs/development/libraries/libQuotient/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, cmake, qtbase, qtmultimedia }:

```suggestion
{ mkDerivation, lib, fetchFromGitHub, cmake, qtbase, qtmultimedia }:
```
