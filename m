From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrit: init at 2019-12-13
Date: Sun, 12 Apr 2020 21:12:10 +0000
Message-ID: <83739.rc407252810@nixpkgs.nixlore.dev>
In-Reply-To: <83739.rc407161368@nixpkgs.nixlore.dev>
References: <83739@nixpkgs.nixlore.dev> <83739.rc407161368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83739#discussion_r407252810
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pyrit/default.nix b/pkgs/tools/security/pyrit/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, lib, fetchFromGitHub, python2Packages, openssl, zlib, libpcap, opencl-headers, ocl-icd }:

Unfortunately, not yet. The message at the top of the README here https://github.com/JPaulMora/Pyrit indicates that they're working on it.
