From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusiondirectory: Init at 1.3
Date: Sun, 28 Jul 2019 17:27:00 +0000
Message-ID: <65511.rc308010596@nixpkgs.nixlore.dev>
In-Reply-To: <65511.patch.251ef7939665@nixpkgs.nixlore.dev>
References: <65511@nixpkgs.nixlore.dev> <65511.patch.251ef7939665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65511#discussion_r308010596
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14383,6 +14383,8 @@ in
>      inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
>    };
>  
> +  fusiondirectory = callPackage ../servers/web-apps/fusiondirectory { };
> +
>    fusionInventory = callPackage ../servers/monitoring/fusion-inventory { };

Should we maybe keep the same formatting structure as ``fusionInventory``?
