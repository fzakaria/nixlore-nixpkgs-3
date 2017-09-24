From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_networking.wireguard:_added_`allowedIpsAsRoutes?= =?utf-8?q?`_boolean_to_control_p=E2=80=A6?=
Date: Sun, 24 Sep 2017 22:01:01 +0000
Message-ID: <29753.rc140669029@nixpkgs.nixlore.dev>
In-Reply-To: <29753.rc140668818@nixpkgs.nixlore.dev>
References: <29753@nixpkgs.nixlore.dev> <29753.rc140668818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29753#discussion_r140669029
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -148,6 +148,15 @@ let
>          for matching all IPv6 addresses.'';
>        };
>  
> +      allowedIPsAsRoutes = mkOption {
> +        example = false;

It will be displayed as part of our generated documentation: `https://nixos.org/nixos/options.html#zsh.enable`
In case of boolean values this is kind of obvious, which is why it is often left out.
