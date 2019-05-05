From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fiona: fix tests on py27 by including mock in checkInputs
Date: Sun, 05 May 2019 12:34:05 +0000
Message-ID: <60936.rc281019421@nixpkgs.nixlore.dev>
In-Reply-To: <60936.rc281001975@nixpkgs.nixlore.dev>
References: <60936@nixpkgs.nixlore.dev> <60936.rc281001975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60936#discussion_r281019421
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
> @@ -35,6 +35,7 @@ buildPythonPackage rec {
>    checkInputs = [
>      pytest
>      boto3
> +    mock

Done
