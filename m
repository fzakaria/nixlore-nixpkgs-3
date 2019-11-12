From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-extras: 4.7.0 -> 5.0.0
Date: Tue, 12 Nov 2019 17:30:19 +0000
Message-ID: <70210.rc345343508@nixpkgs.nixlore.dev>
In-Reply-To: <70210.rc344486477@nixpkgs.nixlore.dev>
References: <70210@nixpkgs.nixlore.dev> <70210.rc344486477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70210#discussion_r345343508
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-extras/default.nix b/pkgs/applications/version-management/git-and-tools/git-extras/default.nix
> @@ -1,16 +1,22 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "git-extras";
> -  version = "4.7.0";
> +  version = "5.0.0";
>  
>    src = fetchurl {
>      url = "https://github.com/tj/git-extras/archive/${version}.tar.gz";

fixed
