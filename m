From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Wed, 28 Nov 2018 17:27:53 +0000
Message-ID: <48049.rc237185304@nixpkgs.nixlore.dev>
In-Reply-To: <48049.rc237169921@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev> <48049.rc237169921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#discussion_r237185304
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qlcplus/default.nix b/pkgs/applications/misc/qlcplus/default.nix
> @@ -5,13 +5,13 @@
> [...]
> -  version = "4.11.2";
> +  version = "4.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "mcallegari";
>      repo = "qlcplus";
>      rev = "QLC+_${version}";
> -    sha256 = "0ry7j8d5mm3h3mzd49xqlagnldmfhfr6plwk73pz62hxr4j58s6w";

ah damn
