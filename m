From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intelmetool: init at 4.8.1
Date: Wed, 12 Dec 2018 08:56:48 +0000
Message-ID: <51679.rc240926209@nixpkgs.nixlore.dev>
In-Reply-To: <51679.patch.bc4c3e5cb915@nixpkgs.nixlore.dev>
References: <51679@nixpkgs.nixlore.dev> <51679.patch.bc4c3e5cb915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51679#discussion_r240926209
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/intelmetool/default.nix b/pkgs/tools/misc/intelmetool/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchgit, zlib, pciutils }:
> +
> +stdenv.mkDerivation rec {
> +  name = "nvramtool-${version}";

Missed a rename here
