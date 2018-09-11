From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 15:56:26 +0000
Message-ID: <46524.rc216723211@nixpkgs.nixlore.dev>
In-Reply-To: <46524.patch.9cef3ee98551@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev> <46524.patch.9cef3ee98551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#discussion_r216723211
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

I think we should not introduce `openssl_1_1_1` attribute, we should rename `openssl_1_1_0` to `openssl_1_1` and use that.
