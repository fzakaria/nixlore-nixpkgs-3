From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 18:45:15 +0000
Message-ID: <46524.rc216779138@nixpkgs.nixlore.dev>
In-Reply-To: <46524.rc216723211@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev> <46524.rc216723211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#discussion_r216779138
X-GitHub-Login: timokau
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

I don't feel strongly either way, but if future 1.1.x versions are expected to break backwards compatibility to 1.1.1, having that version explicitly makes sense to me.
