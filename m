From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libargon2: init at 20161029
Date: Sun, 09 Jul 2017 21:31:05 +0000
Message-ID: <27264.rc126315898@nixpkgs.nixlore.dev>
In-Reply-To: <27264.patch.5160ae5d5c3f@nixpkgs.nixlore.dev>
References: <27264@nixpkgs.nixlore.dev> <27264.patch.5160ae5d5c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27264#discussion_r126315898
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11889,6 +11889,8 @@ with pkgs;
>  
>    libaio = callPackage ../os-specific/linux/libaio { };
>  
> +  libargon2 = callPackage ../development/libraries/libargon { };

You named the directory `libargon2`. Here you referred to `libargon`.
