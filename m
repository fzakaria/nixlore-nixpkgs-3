From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libargon2: init at 20161029
Date: Sun, 09 Jul 2017 21:40:51 +0000
Message-ID: <27264.rc126316068@nixpkgs.nixlore.dev>
In-Reply-To: <27264.rc126315898@nixpkgs.nixlore.dev>
References: <27264@nixpkgs.nixlore.dev> <27264.rc126315898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27264#discussion_r126316068
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11889,6 +11889,8 @@ with pkgs;
>  
>    libaio = callPackage ../os-specific/linux/libaio { };
>  
> +  libargon2 = callPackage ../development/libraries/libargon { };

Thanks. Fixed.
