From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 14 Oct 2019 05:04:32 +0000
Message-ID: <60788.rc334327076@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc328211308@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc328211308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r334327076
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -0,0 +1,77 @@
> +{ nodejs-slim, yarn2nix-moretea, fetchFromGitHub, bundlerEnv,
> +  stdenv, yarn, lib, callPackage, ... }:

done
