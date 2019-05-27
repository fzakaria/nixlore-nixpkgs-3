From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srandrd: init at v0.6.0
Date: Mon, 27 May 2019 08:58:26 +0000
Message-ID: <62106.rc287705144@nixpkgs.nixlore.dev>
In-Reply-To: <62106.patch.ea8de8bbcfec@nixpkgs.nixlore.dev>
References: <62106@nixpkgs.nixlore.dev> <62106.patch.ea8de8bbcfec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62106#discussion_r287705144
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8692,6 +8692,8 @@ in
>  
>    srecord = callPackage ../development/tools/misc/srecord { };
>  
> +  srandrd = callPackage ../tools/X11/srandrd { };

If we want to respect the alphabetical order, this should go one level up.
