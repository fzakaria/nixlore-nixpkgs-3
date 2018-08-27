From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 20:23:00 +0000
Message-ID: <45638.rc213102702@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.d7d7533c1853@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.d7d7533c1853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213102702
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchurl, bash }:
> +
> +stdenv.mkDerivation rec {
> +  name = "incron-0.5.12";
> +  src = fetchurl {

Why not use `fetchFromGitLab`?
