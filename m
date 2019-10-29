From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptopp: 5.6.5 -> 8.2.0
Date: Tue, 29 Oct 2019 08:13:04 +0000
Message-ID: <72199.rc339935807@nixpkgs.nixlore.dev>
In-Reply-To: <72199.patch.82de91fe3032@nixpkgs.nixlore.dev>
References: <72199@nixpkgs.nixlore.dev> <72199.patch.82de91fe3032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72199#discussion_r339935807
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crypto++/default.nix b/pkgs/development/libraries/crypto++/default.nix
> @@ -1,49 +1,41 @@
> -{ fetchFromGitHub, stdenv }:
> +{ stdenv, fetchFromGitHub }:

to fix your eval
```suggestion
{ stdenv, fetchFromGitHub, libtool }:
```
