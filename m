From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ape: init at 6.7-131003
Date: Sun, 22 Apr 2018 15:35:38 +0000
Message-ID: <36957.rc183240948@nixpkgs.nixlore.dev>
In-Reply-To: <36957.patch.63f2c2f73f44@nixpkgs.nixlore.dev>
References: <36957@nixpkgs.nixlore.dev> <36957.patch.63f2c2f73f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36957#discussion_r183240948
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ape/apeclex.nix b/pkgs/applications/misc/ape/apeclex.nix
> @@ -0,0 +1,8 @@
> +{ stdenv, attemptoClex, callPackage }:
> +
> +callPackage ./. {
> +  pname = "ape-clex";
> +  lexicon = "${attemptoClex}/clex_lexicon.pl";
> +  description = "Parser for Attempto Controlled English (ACE) with a large lexicon (~100,000 entries)";

why are these values not in default.nix?
