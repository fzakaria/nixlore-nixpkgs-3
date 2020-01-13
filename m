From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin-stdenv: bootstrap with python3
Date: Mon, 13 Jan 2020 17:23:07 +0000
Message-ID: <77610.rc365927656@nixpkgs.nixlore.dev>
In-Reply-To: <77610.rc365899808@nixpkgs.nixlore.dev>
References: <77610@nixpkgs.nixlore.dev> <77610.rc365899808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77610#discussion_r365927656
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/iproute2mac/default.nix b/pkgs/os-specific/darwin/iproute2mac/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, darwin, python }:
> +{ stdenv, fetchFromGitHub, darwin, python2 }:

Yeah, but it's not a big deal since this isn't used anywhere. Just wanted to remove the last `python` reference in os-specific. 😄
