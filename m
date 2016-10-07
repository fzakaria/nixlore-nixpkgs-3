From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: init at 2016-10-02
Date: Fri, 07 Oct 2016 15:11:36 +0000
Message-ID: <19325.rc82408911@nixpkgs.nixlore.dev>
In-Reply-To: <19325.rc82391088@nixpkgs.nixlore.dev>
References: <19325@nixpkgs.nixlore.dev> <19325.rc82391088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19325#discussion_r82408911
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lf/default.nix b/pkgs/tools/misc/lf/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "lf-unstable-${version}";

yes, just heard about this for the first time.
