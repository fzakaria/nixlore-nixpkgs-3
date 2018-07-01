From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports_shutil_get_terminal_size: 1.0 -> 2018-06-30
Date: Sun, 01 Jul 2018 22:59:08 +0000
Message-ID: <42840.rc199364409@nixpkgs.nixlore.dev>
In-Reply-To: <42840.rc199363927@nixpkgs.nixlore.dev>
References: <42840@nixpkgs.nixlore.dev> <42840.rc199363927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42840#discussion_r199364409
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix b/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix
> @@ -23,4 +31,4 @@ if !(pythonOlder "3.3") then null else buildPythonPackage rec {
>      homepage = https://github.com/chrippa/backports.shutil_get_terminal_size;
>      license = with lib.licenses; [ mit ];
>    };

I doubt there will be another update before the EOL of python 2.7. But sure, I'll maintain just in case.
