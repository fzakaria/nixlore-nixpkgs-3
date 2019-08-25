From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] out-of-tree: init at 1.0.1
Date: Sun, 25 Aug 2019 12:33:52 +0000
Message-ID: <67136.rc317396193@nixpkgs.nixlore.dev>
In-Reply-To: <67136.rc317155954@nixpkgs.nixlore.dev>
References: <67136@nixpkgs.nixlore.dev> <67136.rc317155954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67136#discussion_r317396193
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/out-of-tree/default.nix b/pkgs/development/tools/out-of-tree/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoPackage, fetchgit, qemu, docker }:
> +
> +buildGoPackage rec {
> +  pname = "out-of-tree";
> +  version = "1.0.1";
> +
> +  buildInputs = [ qemu docker ];

fixed
