From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 12:39:53 +0000
Message-ID: <34809.rc167398100@nixpkgs.nixlore.dev>
In-Reply-To: <34809.patch.230b640ea612@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev> <34809.patch.230b640ea612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#discussion_r167398100
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20422,12 +20414,12 @@ EOF
>    trollius = callPackage ../development/python-modules/trollius {};
>  
>    neovim = buildPythonPackage rec {

Please move neovim out of `python-packages.nix`
