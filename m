From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: init at 2.5.7
Date: Sat, 09 Dec 2017 08:41:40 +0000
Message-ID: <32419.rc155916703@nixpkgs.nixlore.dev>
In-Reply-To: <32419.patch.eda63dfabb1e@nixpkgs.nixlore.dev>
References: <32419@nixpkgs.nixlore.dev> <32419.patch.eda63dfabb1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32419#discussion_r155916703
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/lynis/default.nix b/pkgs/tools/security/lynis/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, makeWrapper, fetchFromGitHub, gawk, perl }:
> +
> +stdenv.mkDerivation rec {
> +  pkgName = "lynis";

Note that `pname` is commonly used.
