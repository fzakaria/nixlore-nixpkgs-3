From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ovito: init at 3.0.0
Date: Sun, 04 Nov 2018 13:46:27 +0000
Message-ID: <46846.rc230589480@nixpkgs.nixlore.dev>
In-Reply-To: <46846.rc230583023@nixpkgs.nixlore.dev>
References: <46846@nixpkgs.nixlore.dev> <46846.rc230583023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46846#discussion_r230589480
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/ovito/default.nix b/pkgs/applications/science/chemistry/ovito/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchgit
> +, pkgs, cmake

Fixed. Turns out `pkgs` was not being using in the derivation.
