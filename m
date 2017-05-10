From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: mount private /tmp
Date: Wed, 10 May 2017 10:59:50 +0000
Message-ID: <25670.rc115711430@nixpkgs.nixlore.dev>
In-Reply-To: <25670.patch.731917a800aa@nixpkgs.nixlore.dev>
References: <25670@nixpkgs.nixlore.dev> <25670.patch.731917a800aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25670#discussion_r115711430
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -324,6 +324,8 @@ in
>                fi
>              ''}
>            '';
> +
> +          serviceConfig.PrivateTemp = true;

It's called `PrivateTmp`.
