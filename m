From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Criterion package
Date: Sat, 11 Aug 2018 18:35:35 +0000
Message-ID: <44911.rc209434414@nixpkgs.nixlore.dev>
In-Reply-To: <44911.patch.fe6912ecf3fa@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev> <44911.patch.fe6912ecf3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911#discussion_r209434414
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/csptr/default.nix b/pkgs/development/libraries/csptr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "csptr-2.0.4";
> +  src = fetchFromGitHub {
> +    owner = "Snaipe";
> +    repo = "libcsptr";
> +    rev = "82d3b1beafe7ed9f13f75e0d3367c60205e10f27";
> +    sha256 = "0i1498h2i6zq3fn3zf3iw7glv6brn597165hnibgwccqa8sh3ich";
> +    fetchSubmodules = true;

There does not seem to be any submodule to fetch.
