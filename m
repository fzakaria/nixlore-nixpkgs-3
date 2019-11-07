From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] xandikos: init at 0.0.6
Date: Thu, 07 Nov 2019 19:28:46 +0000
Message-ID: <31096.rc343832036@nixpkgs.nixlore.dev>
In-Reply-To: <31096.patch.ae0a6270615d@nixpkgs.nixlore.dev>
References: <31096@nixpkgs.nixlore.dev> <31096.patch.ae0a6270615d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31096#discussion_r343832036
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -340,6 +340,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      xandikos = 316;

Can we utilize systemd's `DynamicUser` here?
