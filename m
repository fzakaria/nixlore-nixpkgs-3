From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nanoleaf: init at 0.4.1
Date: Fri, 23 Nov 2018 14:04:39 +0000
Message-ID: <50931.rc235949999@nixpkgs.nixlore.dev>
In-Reply-To: <50931.patch.c598aab31fc9@nixpkgs.nixlore.dev>
References: <50931@nixpkgs.nixlore.dev> <50931.patch.c598aab31fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50931#discussion_r235949999
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanoleaf/default.nix b/pkgs/development/python-modules/nanoleaf/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonPackage, fetchPypi, requests }: #, lxml, requests, tkinter }:

What's going on with the commented out code?
