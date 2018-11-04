From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ovito: init at 3.0.0
Date: Sun, 04 Nov 2018 10:25:17 +0000
Message-ID: <46846.rc230583023@nixpkgs.nixlore.dev>
In-Reply-To: <46846.r171356730@nixpkgs.nixlore.dev>
References: <46846@nixpkgs.nixlore.dev> <46846.r171356730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46846#discussion_r230583023
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/ovito/default.nix b/pkgs/applications/science/chemistry/ovito/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchgit
> +, pkgs, cmake

don't pass in `pkgs`
