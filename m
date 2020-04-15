From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_ocamlPackages.janeStreet:_0.12_=E2=86=92_0.13?=
Date: Wed, 15 Apr 2020 09:44:23 +0000
Message-ID: <85137.rc408715296@nixpkgs.nixlore.dev>
In-Reply-To: <85137.rc408708439@nixpkgs.nixlore.dev>
References: <85137@nixpkgs.nixlore.dev> <85137.rc408708439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85137#discussion_r408715296
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_13.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_13.nix
> @@ -0,0 +1,19 @@
> [...]
> +{ pname, version ? defaultVersion, hash, ...}@args:
> +
> +buildDunePackage (args // {
> +  inherit version;
> +
> +  minimumOCamlVersion = "4.08";
> +
> +  src = fetchFromGitHub {

Oh right, probably not worth it...
