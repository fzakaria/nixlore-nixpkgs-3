From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dkimpy: init -> 0.6.1
Date: Wed, 19 Apr 2017 16:40:24 +0000
Message-ID: <25021.rc112253696@nixpkgs.nixlore.dev>
In-Reply-To: <25021.rc112234854@nixpkgs.nixlore.dev>
References: <25021@nixpkgs.nixlore.dev> <25021.rc112234854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25021#discussion_r112253696
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dkimpy/default.nix b/pkgs/tools/security/dkimpy/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, pythonPackages, fetchurl, openssl, makeWrapper }:

I don't really understand what you mean precisely. I included pythonPackages in line 3, using: "with pythonPackages;" - but that could be the wrong one, you think? Are you suggesting I should add pytest to line 1, or change pythonPackages in line 1 or line 3 to pkgs.pythonPackages?
