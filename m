From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: init unstable at version 2017-12-11
Date: Thu, 14 Dec 2017 13:16:08 +0000
Message-ID: <32648.rc156939940@nixpkgs.nixlore.dev>
In-Reply-To: <32648.patch.c780dba59c8d@nixpkgs.nixlore.dev>
References: <32648@nixpkgs.nixlore.dev> <32648.patch.c780dba59c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32648#discussion_r156939940
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/unstable.nix b/pkgs/applications/science/electronics/kicad/unstable.nix
> @@ -0,0 +1,52 @@
> +{ config, wxGTK, lib, pkgs, stdenv, fetchFromGitHub, cmake, mesa, zlib

- `config` is not used
- `pkgs` should be removed
