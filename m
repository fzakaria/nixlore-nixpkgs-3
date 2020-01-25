From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscrypt-proxy2 service: init
Date: Sat, 25 Jan 2020 13:32:47 +0000
Message-ID: <72815.rc370933715@nixpkgs.nixlore.dev>
In-Reply-To: <72815.rc368727444@nixpkgs.nixlore.dev>
References: <72815@nixpkgs.nixlore.dev> <72815.rc368727444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72815#discussion_r370933715
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -585,7 +585,7 @@
>    ./services/networking/dhcpd.nix
>    ./services/networking/dnscache.nix
>    ./services/networking/dnschain.nix
> -  ./services/networking/dnscrypt-proxy.nix

Shouldn't that be done via an import in dnscrypt-proxy2.nix?
