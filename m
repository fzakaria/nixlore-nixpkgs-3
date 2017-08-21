From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager_iodine: init at 1.2.0
Date: Mon, 21 Aug 2017 20:30:15 +0000
Message-ID: <28305.rc134323928@nixpkgs.nixlore.dev>
In-Reply-To: <28305.rc134125678@nixpkgs.nixlore.dev>
References: <28305@nixpkgs.nixlore.dev> <28305.rc134125678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28305#discussion_r134323928
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -297,6 +297,7 @@
>        clickhouse = 278;
>        rslsync = 279;
>        minio = 280;
> +      nm-iodine = 281;

If there is no reason to use a static uid, please consider using a dynamic uid instead.
