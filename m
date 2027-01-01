From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: tighten the sandbox
Date: Fri, 01 Jan 2027 19:34:23 +0000
Message-ID: <596832.rc5118505528@nixpkgs.nixlore.dev>
In-Reply-To: <596832.rc5019023631@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.rc5019023631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5118505528
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101193423.im4MQpGY4w3Ob4WXecjKv5GMvXUqUvBCzDsyRoQePK0@z>

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -267,6 +289,25 @@ in
>          '';
>        };
>  
> +      randomxFullMem =

ok
