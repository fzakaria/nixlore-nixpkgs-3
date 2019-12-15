From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dolt: init at 0.12.0
Date: Sun, 15 Dec 2019 21:09:29 +0000
Message-ID: <75693.rc358006074@nixpkgs.nixlore.dev>
In-Reply-To: <75693.rc357997704@nixpkgs.nixlore.dev>
References: <75693@nixpkgs.nixlore.dev> <75693.rc357997704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75693#discussion_r358006074
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/dolt/default.nix b/pkgs/servers/sql/dolt/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, lib, buildGoModule }:
> +
> +buildGoModule rec {
> +    name = "dolt-${version}";

:+1: changed docs as well
