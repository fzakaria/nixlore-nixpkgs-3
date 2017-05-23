From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c14: c14-cli-2016-09-09 -> c14-cli-2017-20-05
Date: Tue, 23 May 2017 07:36:39 +0000
Message-ID: <25948.rc117918663@nixpkgs.nixlore.dev>
In-Reply-To: <25948.patch.52b41c5a30cb@nixpkgs.nixlore.dev>
References: <25948@nixpkgs.nixlore.dev> <25948.patch.52b41c5a30cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25948#discussion_r117918663
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
> @@ -1,14 +1,15 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:

I would switch back to `fetchFromGitHub` and removed unneeded other fetchers.
