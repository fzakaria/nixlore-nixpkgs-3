From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: init at 2016-10-02
Date: Fri, 07 Oct 2016 13:43:21 +0000
Message-ID: <19325.rc82391088@nixpkgs.nixlore.dev>
In-Reply-To: <19325.patch.8d17e634651e@nixpkgs.nixlore.dev>
References: <19325@nixpkgs.nixlore.dev> <19325.patch.8d17e634651e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19325#discussion_r82391088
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

please drop the unstable prefix
