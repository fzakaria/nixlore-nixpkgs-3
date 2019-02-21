From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Thu, 21 Feb 2019 08:59:42 +0000
Message-ID: <56135.rc258832405@nixpkgs.nixlore.dev>
In-Reply-To: <56135.patch.47519a1e4ef4@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.patch.47519a1e4ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r258832405
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio-ffmpeg/default.nix b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, isPy3k

not used even though it should be according to their README
