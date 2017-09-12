From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Tue, 12 Sep 2017 15:27:49 +0000
Message-ID: <27688.rc138382557@nixpkgs.nixlore.dev>
In-Reply-To: <27688.rc135607131@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev> <27688.rc135607131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#discussion_r138382557
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -189,6 +223,30 @@ let
>          '';
>        };
>  
> +      ipv4Routes = mkOption {

So, what about `ip{4,6}.{routes,addresses}`?
