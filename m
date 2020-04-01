From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 01:54:17 +0000
Message-ID: <61253.rc401312354@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc401310350@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc401310350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401312354
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/machine-learning/resnet/default.nix b/pkgs/data/machine-learning/resnet/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenvNoCC, fetchurl }:
> +let
> +  srcs = {
> +    resnet50 = fetchurl {

This is not what you do:
https://github.com/NixOS/nixpkgs/pull/61253/commits/e04a6a6363b8fe10d4f3f5eb6f6fc21986864067#diff-42048d91301b80ddde645ac463ec646dR137-R138
But, sure, it's your choice.
