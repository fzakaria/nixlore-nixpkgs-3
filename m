From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ds4drv & deps
Date: Thu, 09 Mar 2017 14:58:03 +0000
Message-ID: <23664.rc105182055@nixpkgs.nixlore.dev>
In-Reply-To: <23664.patch.61edb1cb2ec3@nixpkgs.nixlore.dev>
References: <23664@nixpkgs.nixlore.dev> <23664.patch.61edb1cb2ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23664#discussion_r105182055
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21202,11 +21202,11 @@ in {
>  
>    pyudev = buildPythonPackage rec {

If you have the time, please also move this package to an external file in `./pkgs/development/python-modules`. This is currently what we do with every python package update.
