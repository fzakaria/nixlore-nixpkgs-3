From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] compactor: init at 0.11.0
Date: Tue, 27 Mar 2018 17:28:09 +0000
Message-ID: <37680.rc177507336@nixpkgs.nixlore.dev>
In-Reply-To: <37680.rc176951507@nixpkgs.nixlore.dev>
References: <37680@nixpkgs.nixlore.dev> <37680.rc176951507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37680#discussion_r177507336
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cddl/default.nix b/pkgs/development/tools/cddl/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, bundlerEnv, ruby }:
> +
> +bundlerEnv rec {

@fdns is it used just for the command in bin?
