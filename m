From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscrypt-proxy2 service: init
Date: Mon, 20 Jan 2020 21:13:23 +0000
Message-ID: <72815.rc368727444@nixpkgs.nixlore.dev>
In-Reply-To: <72815.patch.4d034525b949@nixpkgs.nixlore.dev>
References: <72815@nixpkgs.nixlore.dev> <72815.patch.4d034525b949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72815#discussion_r368727444
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -585,7 +585,7 @@
>    ./services/networking/dhcpd.nix
>    ./services/networking/dnscache.nix
>    ./services/networking/dnschain.nix
> -  ./services/networking/dnscrypt-proxy.nix

Add an entry in `nixos/modules/rename.nix` to mark this module as removed
