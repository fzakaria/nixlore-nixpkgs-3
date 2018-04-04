From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_custom: fix missing argument and add test
Date: Wed, 04 Apr 2018 16:38:25 +0000
Message-ID: <38034.rc179206816@nixpkgs.nixlore.dev>
In-Reply-To: <38034.patch.b5d54b04b5e2@nixpkgs.nixlore.dev>
References: <38034@nixpkgs.nixlore.dev> <38034.patch.b5d54b04b5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38034#discussion_r179206816
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -35,6 +35,8 @@ in {
>    extraMeta ? {},
>    # Whether to utilize the controversial import-from-derivation feature to parse the config
>    allowImportFromDerivation ? false,
> +  # ignored
> +  features ? null,

Excuse me if I'm missing something obvious -- is this change necessary? Am I missing something?
