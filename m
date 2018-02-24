From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Sat, 24 Feb 2018 07:44:22 +0000
Message-ID: <35175.rc170414770@nixpkgs.nixlore.dev>
In-Reply-To: <35175.r99106020@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev> <35175.r99106020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#discussion_r170414770
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/transit-relay.nix b/pkgs/development/python-modules/magic-wormhole/transit-relay.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi, twisted, mock }:

this is a separate package and should thus have its own folder
