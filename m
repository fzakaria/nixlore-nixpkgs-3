From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Tue, 09 Feb 2021 00:00:13 +0000
Message-ID: <58962.rc572462663@nixpkgs.nixlore.dev>
In-Reply-To: <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev> <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#discussion_r572462663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, mkDerivation, fetchFromGitHub, cmake, pkgconfig, boost, capstone

```suggestion
{ stdenv, mkDerivation, fetchFromGitHub, cmake, pkg-config, boost, capstone
```
