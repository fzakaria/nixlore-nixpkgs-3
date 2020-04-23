From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8812au: 5.2.20.2_28373.20190903 -> 5.6.4.2_35491.20200318
Date: Thu, 23 Apr 2020 17:18:35 +0000
Message-ID: <85705.rc413979828@nixpkgs.nixlore.dev>
In-Reply-To: <85705.rc413977452@nixpkgs.nixlore.dev>
References: <85705@nixpkgs.nixlore.dev> <85705.rc413977452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85705#discussion_r413979828
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
> @@ -2,13 +2,13 @@
> [...]
> -    repo = "rtl8812au-driver-5.2.20";
> -    rev = "30d47a0a3f43ccb19e8fd59fe93d74a955147bf2";
> -    sha256 = "1fy0f8ihxd0i5kr8gmky8v8xl0ns6bhxfdn64c97c5irzdvg37sr";
> +    owner = "gordboy";
> +    repo = "rtl8812au-5.6.4.2";
> +    rev = "49e98ff9bfdbe2ddce843808713de383132002e0";
> +    sha256 = "0f4isqasm9rli5v6a7xpphyh509wdxs1zcfvgdsnyhnv8amhqxgs";
>    };

The `zebulon2` repo is a fork of the `gordboy` one and in the past contained some additional fixes. Now the situation has reversed and the `gordboy` repo contains the most recent fixes for linux 5.6.
