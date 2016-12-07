From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Wed, 07 Dec 2016 10:30:22 +0000
Message-ID: <20656.rc91265127@nixpkgs.nixlore.dev>
In-Reply-To: <20656.rc91109288@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev> <20656.rc91109288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#discussion_r91265127
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/proxy.nix b/pkgs/applications/virtualization/docker/proxy.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, lib, fetchFromGitHub, go, docker }:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {

Oh right, I'll do that 👼
