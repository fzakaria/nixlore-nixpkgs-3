From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 17:15:41 +0000
Message-ID: <46524.rc216749621@nixpkgs.nixlore.dev>
In-Reply-To: <46524.rc216723211@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev> <46524.rc216723211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#discussion_r216749621
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11454,7 +11456,7 @@ with pkgs;
>        };
>      })
>      openssl_1_0_2
> -    openssl_1_1_0;
> +    openssl_1_1_1;

No, it does not have to be changed in this PR, and it may be left as is: AFAIK `openssl_1_0_1` and `openssl_1_0_2` were incompatible.
