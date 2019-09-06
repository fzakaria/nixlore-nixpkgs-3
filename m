From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.12.3 -> 1.17.0
Date: Fri, 06 Sep 2019 19:11:25 +0000
Message-ID: <68183.rc321873316@nixpkgs.nixlore.dev>
In-Reply-To: <68183.rc321589735@nixpkgs.nixlore.dev>
References: <68183@nixpkgs.nixlore.dev> <68183.rc321589735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68183#discussion_r321873316
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
> @@ -2,12 +2,12 @@
>  , pytest, pytestrunner, pytestcov, mock, glibcLocales, lxml, boto3, requests, click, configparser }:
>  
>  buildPythonPackage rec {
> -  version = "1.12.3";
>    pname = "aws-adfs";
> +  version = "1.17.0";

That's weird - it appears to be python 2 and 3 libraries. Same happens for me on macos 10.13.

Non-nixos linux x86_64, both work fine for me though.
