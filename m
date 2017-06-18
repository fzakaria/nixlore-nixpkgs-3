From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebulk: 0.8.2 -> 0.9.0
Date: Sun, 18 Jun 2017 20:39:48 +0000
Message-ID: <26534.rc122600384@nixpkgs.nixlore.dev>
In-Reply-To: <26534.rc122462013@nixpkgs.nixlore.dev>
References: <26534@nixpkgs.nixlore.dev> <26534.rc122462013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26534#discussion_r122600384
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11914,12 +11914,12 @@ in {
>    guessit = callPackage ../development/python-modules/guessit { };
>  
>    rebulk = buildPythonPackage rec {

This has already been done and submitted in commit a9aefdeac9a8444b53931233b86f998561a9c89d by you.

I'll close this pull request.
