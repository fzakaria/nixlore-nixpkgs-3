From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vdirsyncer: Convert to a python module
Date: Sun, 17 May 2020 08:16:43 +0000
Message-ID: <87865.rc426232072@nixpkgs.nixlore.dev>
In-Reply-To: <87865.rc425937152@nixpkgs.nixlore.dev>
References: <87865@nixpkgs.nixlore.dev> <87865.rc425937152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87865#discussion_r426232072
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/stable.nix b/pkgs/development/python-modules/vdirsyncer/stable.nix
> @@ -1,27 +1,53 @@
> [...]
> +}:
>  
>  # Packaging documentation at:
>  # https://github.com/pimutils/vdirsyncer/blob/0.16.7/docs/packaging.rst
> -python3Packages.buildPythonApplication rec {
> +buildPythonPackage rec {
>    version = "0.16.7";
>    pname = "vdirsyncer";

:1234:
