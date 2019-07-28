From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Sun, 28 Jul 2019 10:18:43 +0000
Message-ID: <65469.rc307994798@nixpkgs.nixlore.dev>
In-Reply-To: <65469.rc307993718@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev> <65469.rc307993718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#discussion_r307994798
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23607,10 +23611,10 @@ in
> [...]
> -      storeDir = config.nix.storeDir or "/nix/store";
> -      stateDir = config.nix.stateDir or "/nix/var";
> -      boehmgc = boehmgc.override { enableLargeConfig = true; };
> -      })
> +    storeDir = config.nix.storeDir or "/nix/store";
> +    stateDir = config.nix.stateDir or "/nix/var";
> +    boehmgc = boehmgc.override { enableLargeConfig = true; };
> +  })

Ah, sorry about that, had auto-formatting enabled for nix files, will ensure that is not part of the final squash
