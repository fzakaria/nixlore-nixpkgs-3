From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Treewide: update some problematic homepages
Date: Sun, 08 Dec 2019 18:19:27 +0000
Message-ID: <75270.rc355204661@nixpkgs.nixlore.dev>
In-Reply-To: <75270.patch.22fd7f8b5c28@nixpkgs.nixlore.dev>
References: <75270@nixpkgs.nixlore.dev> <75270.patch.22fd7f8b5c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75270#discussion_r355204661
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extras/default.nix b/pkgs/development/python-modules/extras/default.nix
> @@ -16,8 +16,8 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    meta = {
> -    description = "A module provides basic functions for parsing mime-type names and matching them against a list of media-ranges";
> -    homepage = https://code.google.com/p/mimeparse/;
> +    description = "Useful extra bits for Python - things that should be in the standard library";
> +    homepage = "https://github.com/testing-cabal/extras";

lol, good catch
