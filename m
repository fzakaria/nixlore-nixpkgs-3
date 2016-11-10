From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix crash at startup with open source radeon drivers
Date: Thu, 10 Nov 2016 01:24:18 +0000
Message-ID: <20269.rc87313804@nixpkgs.nixlore.dev>
In-Reply-To: <20269.rc87214960@nixpkgs.nixlore.dev>
References: <20269@nixpkgs.nixlore.dev> <20269.rc87214960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20269#discussion_r87313804
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8702,7 +8702,8 @@ in
>      })
>      openssl_1_0_1
>      openssl_1_0_2
> -    openssl_1_1_0;
> +    openssl_1_1_0
> +    openssl_1_0_2-steam;

Yeah, good call.  Updated.
