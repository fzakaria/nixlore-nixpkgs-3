From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager_iodine: init at 1.2.0
Date: Mon, 21 Aug 2017 19:19:32 +0000
Message-ID: <28305.rc134308822@nixpkgs.nixlore.dev>
In-Reply-To: <28305.rc134125678@nixpkgs.nixlore.dev>
References: <28305@nixpkgs.nixlore.dev> <28305.rc134125678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28305#discussion_r134308822
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -297,6 +297,7 @@
>        clickhouse = 278;
>        rslsync = 279;
>        minio = 280;
> +      nm-iodine = 281;

Honnestly, I just duplicated the code for the nm-openvpn module.
