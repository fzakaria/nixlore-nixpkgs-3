From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circus: fix incompatible dependency of python-circus
Date: Mon, 11 Nov 2019 10:20:08 +0000
Message-ID: <73199.rc344642931@nixpkgs.nixlore.dev>
In-Reply-To: <73199.patch.6eee1d67c70e@nixpkgs.nixlore.dev>
References: <73199@nixpkgs.nixlore.dev> <73199.patch.6eee1d67c70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73199#discussion_r344642931
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/circus/default.nix b/pkgs/tools/networking/circus/default.nix
> @@ -1,7 +1,7 @@
> -{ stdenv, buildPythonPackage, fetchPypi

pass in python3 instead of the python packages
