From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.6.2 -> 0.6.3
Date: Fri, 11 Jan 2019 05:02:53 +0000
Message-ID: <53732.rc247004020@nixpkgs.nixlore.dev>
In-Reply-To: <53732.patch.ca67e6518229@nixpkgs.nixlore.dev>
References: <53732@nixpkgs.nixlore.dev> <53732.patch.ca67e6518229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53732#discussion_r247004020
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/clightning.nix b/pkgs/applications/altcoins/clightning.nix
> @@ -1,22 +1,22 @@
> [...]
>  
>  with stdenv.lib;
>  stdenv.mkDerivation rec {
>    name = "clightning-${version}";
> -  version = "0.6.2";
> +  version = "0.6.3";
>  
>    src = fetchFromGitHub {

this should probably be using the official release zips now
