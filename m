From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpdump: init at v0.31
Date: Wed, 05 Oct 2016 15:54:25 +0000
Message-ID: <19257.rc82006895@nixpkgs.nixlore.dev>
In-Reply-To: <19257.rc81989579@nixpkgs.nixlore.dev>
References: <19257@nixpkgs.nixlore.dev> <19257.rc81989579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19257#discussion_r82006895
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pgpdump/default.nix b/pkgs/tools/security/pgpdump/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "pgpdump-${version}";
> +  version = "v0.31";
> +
> +  src = fetchurl {

Thanks :+1: 

I fixed the version (I'm now prefixing the 'v' in `rev = "v${version}"` - hope thats ok) and I switched to `fetchFromGitHub`.
