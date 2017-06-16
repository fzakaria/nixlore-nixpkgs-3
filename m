From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebulk: 0.8.2 -> 0.9.0
Date: Fri, 16 Jun 2017 14:58:57 +0000
Message-ID: <26534.rc122462013@nixpkgs.nixlore.dev>
In-Reply-To: <26534.patch.157223b968cc@nixpkgs.nixlore.dev>
References: <26534@nixpkgs.nixlore.dev> <26534.patch.157223b968cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26534#discussion_r122462013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11914,12 +11914,12 @@ in {
>    guessit = callPackage ../development/python-modules/guessit { };
>  
>    rebulk = buildPythonPackage rec {

Please also move this expression out of python-packages.nix as described in the header of this file.
