From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Tue, 28 May 2019 02:54:36 +0000
Message-ID: <62137.rc287914478@nixpkgs.nixlore.dev>
In-Reply-To: <62137.patch.bf218e6cbce2@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.patch.bf218e6cbce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r287914478
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vlc/default.nix b/pkgs/development/python-modules/python-vlc/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi, python3Packages, vlc }:

You should replace `python3Packages` with `setuptools` I believe.
