From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: 2.2.5 -> 2.2.6
Date: Thu, 24 Jan 2019 17:36:58 +0000
Message-ID: <54520.rc250707736@nixpkgs.nixlore.dev>
In-Reply-To: <54520.rc250491679@nixpkgs.nixlore.dev>
References: <54520@nixpkgs.nixlore.dev> <54520.rc250491679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54520#discussion_r250707736
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/sherpa/default.nix b/pkgs/applications/science/physics/sherpa/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "sherpa-${version}";
> -  version = "2.2.5";
> +  version = "2.2.6";
>  
>    src = fetchurl {

@etu 
The gitlab release page [1] still points to hepforge for download, so I think this is fine for now. Also, I just checked that switching to fetching from git tag gives a slightly different source code than what is in the released tarball.

[1] https://gitlab.com/sherpa-team/sherpa/releases
