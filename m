From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timg: init at 2020-04-09, tiv: init at 2020-04-09
Date: Tue, 08 Sep 2020 12:52:04 +0000
Message-ID: <85697.rc484890745@nixpkgs.nixlore.dev>
In-Reply-To: <85697.patch.f55c65a08da7@nixpkgs.nixlore.dev>
References: <85697@nixpkgs.nixlore.dev> <85697.patch.f55c65a08da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85697#discussion_r484890745
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/timg/default.nix b/pkgs/tools/misc/timg/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, pkgs, fetchFromGitHub }:

although this is possible, its preferred to explicitly import the packages and not the whole pkgs set.
