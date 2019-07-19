From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 06:57:39 +0000
Message-ID: <64962.rc305223568@nixpkgs.nixlore.dev>
In-Reply-To: <64962.patch.f307f9c9f254@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.patch.f307f9c9f254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305223568
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/h3/default.nix b/pkgs/development/misc/h3/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv
> +, cmake
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "h3-${version}";

pname
