From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cointop: init at 2018-05-03
Date: Thu, 03 May 2018 12:30:13 +0000
Message-ID: <39920.rc185780704@nixpkgs.nixlore.dev>
In-Reply-To: <39920.patch.7c644a51a62c@nixpkgs.nixlore.dev>
References: <39920@nixpkgs.nixlore.dev> <39920.patch.7c644a51a62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39920#discussion_r185780704
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cointop/default.nix b/pkgs/applications/misc/cointop/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:

are `fetchhg, fetchbzr, fetchsvn` really needed here?
