From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: init at 0.16.0
Date: Fri, 19 Oct 2018 07:08:19 +0000
Message-ID: <48578.rc226550790@nixpkgs.nixlore.dev>
In-Reply-To: <48578.patch.241230d0518c@nixpkgs.nixlore.dev>
References: <48578@nixpkgs.nixlore.dev> <48578.patch.241230d0518c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48578#discussion_r226550790
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skaffold/default.nix b/pkgs/development/tools/skaffold/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:

`stdenv` is not used
