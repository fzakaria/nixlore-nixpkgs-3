From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: use pname and standardize meta
Date: Tue, 28 May 2019 14:29:20 +0000
Message-ID: <62158.rc288135174@nixpkgs.nixlore.dev>
In-Reply-To: <62158.patch.072f4d61c066@nixpkgs.nixlore.dev>
References: <62158@nixpkgs.nixlore.dev> <62158.patch.072f4d61c066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62158#discussion_r288135174
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/swig/3.x.nix b/pkgs/development/tools/misc/swig/3.x.nix
> @@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [ "--without-tcl" ];
>  
> +  # Disable ccache documentation as it needs yodl

Just fixing a small grammar mistake while I'm here, and moving the comment out of the `postPatch` so it can be updated without a rebuild.
