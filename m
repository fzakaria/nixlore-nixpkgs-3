From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cherrytree: fix build
Date: Tue, 29 Oct 2019 20:25:56 +0000
Message-ID: <72261.rc340306646@nixpkgs.nixlore.dev>
In-Reply-To: <72261.patch.4932be491c06@nixpkgs.nixlore.dev>
References: <72261@nixpkgs.nixlore.dev> <72261.patch.4932be491c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72261#discussion_r340306646
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cherrytree/default.nix b/pkgs/applications/misc/cherrytree/default.nix
> @@ -1,8 +1,7 @@
> -{ stdenv, fetchurl, pythonPackages, gettext }:
> +{ stdenv, fetchurl, python, gettext }:

Can be `pythonPackages` again.
