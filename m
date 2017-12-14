From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: init unstable at version 2017-12-11
Date: Thu, 14 Dec 2017 14:22:40 +0000
Message-ID: <32648.rc156955940@nixpkgs.nixlore.dev>
In-Reply-To: <32648.rc156939940@nixpkgs.nixlore.dev>
References: <32648@nixpkgs.nixlore.dev> <32648.rc156939940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32648#discussion_r156955940
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/unstable.nix b/pkgs/applications/science/electronics/kicad/unstable.nix
> @@ -0,0 +1,52 @@
> +{ config, wxGTK, lib, pkgs, stdenv, fetchFromGitHub, cmake, mesa, zlib

Done locally.
Should I squash it in the previous commit to update the PR, or add a new commit?
