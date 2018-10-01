From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Mon, 01 Oct 2018 19:44:48 +0000
Message-ID: <44077.rc221732656@nixpkgs.nixlore.dev>
In-Reply-To: <44077.patch.5ebf16dc9e20@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev> <44077.patch.5ebf16dc9e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#discussion_r221732656
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slic3r/prusa3d.nix b/pkgs/applications/misc/slic3r/prusa3d.nix
> @@ -72,6 +76,8 @@ stdenv.mkDerivation rec {
>      XMLSAX
>    ]);
>  
> +  NLOPT = "${nlopt}";

What does this do? Please document.
