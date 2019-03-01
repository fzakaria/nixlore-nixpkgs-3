From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Thonny: 3.0.5 -> 3.1.2
Date: Fri, 01 Mar 2019 04:59:05 +0000
Message-ID: <56434.rc261479779@nixpkgs.nixlore.dev>
In-Reply-To: <56434.rc260505538@nixpkgs.nixlore.dev>
References: <56434@nixpkgs.nixlore.dev> <56434.rc260505538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56434#discussion_r261479779
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asttokens/1.6.nix b/pkgs/development/python-modules/asttokens/1.6.nix
> @@ -0,0 +1,39 @@
> +{ lib, fetchPypi, buildPythonPackage, pythonOlder, isPyPy

Why are you adding a file called 1.6.nix in asttokens that contains a definition for a package called asteroid? Does Thonny depend on asteroid?
