From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusiondirectory: Init at 1.3
Date: Sun, 28 Jul 2019 17:44:39 +0000
Message-ID: <65511.rc308011129@nixpkgs.nixlore.dev>
In-Reply-To: <65511.rc308010596@nixpkgs.nixlore.dev>
References: <65511@nixpkgs.nixlore.dev> <65511.rc308010596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65511#discussion_r308011129
X-GitHub-Login: dasJ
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

What do you mean? FusionDirectory is not a monitoring tool, it's a webapp for managing LDAP trees.
