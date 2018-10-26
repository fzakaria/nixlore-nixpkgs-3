From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux headers: Cleanup
Date: Fri, 26 Oct 2018 01:49:48 +0000
Message-ID: <49129.rc228385762@nixpkgs.nixlore.dev>
In-Reply-To: <49129.patch.1b77815d251d@nixpkgs.nixlore.dev>
References: <49129@nixpkgs.nixlore.dev> <49129.patch.1b77815d251d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49129#discussion_r228385762
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -77,17 +68,14 @@ let
> [...]
> -  });
> +  };
>  in {
>  
>    linuxHeaders = common {
>      version = "4.18.3";
>      sha256 = "1m23hjd02bg8mqnd8dc4z4m3kxds1cyrc6j5saiwnhzbz373rvc1";
>      # TODO make unconditional next mass rebuild

Can drop the comment ^ too
