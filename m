From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin-stdenv: bootstrap with python3
Date: Mon, 13 Jan 2020 16:29:35 +0000
Message-ID: <77610.rc365899808@nixpkgs.nixlore.dev>
In-Reply-To: <77610.patch.c05efedd4d23@nixpkgs.nixlore.dev>
References: <77610@nixpkgs.nixlore.dev> <77610.patch.c05efedd4d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77610#discussion_r365899808
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/iproute2mac/default.nix b/pkgs/os-specific/darwin/iproute2mac/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, darwin, python }:
> +{ stdenv, fetchFromGitHub, darwin, python2 }:

we should open a ticket upstream about lack of python3 support.
