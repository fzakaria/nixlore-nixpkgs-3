From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dobi: init at 0.8
Date: Sun, 12 Mar 2017 20:19:41 +0000
Message-ID: <20124.rc105567783@nixpkgs.nixlore.dev>
In-Reply-To: <20124.rc105563381@nixpkgs.nixlore.dev>
References: <20124@nixpkgs.nixlore.dev> <20124.rc105563381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20124#discussion_r105567783
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dobi/default.nix b/pkgs/development/tools/dobi/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "dobi-${version}";
> +  version = "v0.8";

ohh 😅
