From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports_shutil_get_terminal_size: 1.0 -> 2018-06-30
Date: Sun, 01 Jul 2018 22:38:17 +0000
Message-ID: <42840.rc199363927@nixpkgs.nixlore.dev>
In-Reply-To: <42840.patch.091dc80993ac@nixpkgs.nixlore.dev>
References: <42840@nixpkgs.nixlore.dev> <42840.patch.091dc80993ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42840#discussion_r199363927
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix b/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix
> @@ -23,4 +31,4 @@ if !(pythonOlder "3.3") then null else buildPythonPackage rec {
>      homepage = https://github.com/chrippa/backports.shutil_get_terminal_size;
>      license = with lib.licenses; [ mit ];
>    };

Do you want to maintain this? Packages not fetched from PyPI need someone updating them by hand.
