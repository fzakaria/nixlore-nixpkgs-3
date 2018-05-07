From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1-init: add support for the ability of specify a name of squashfs image
Date: Mon, 07 May 2018 12:50:54 +0000
Message-ID: <9722.rc186413030@nixpkgs.nixlore.dev>
In-Reply-To: <9722.patch.9637c9c1941c@nixpkgs.nixlore.dev>
References: <9722@nixpkgs.nixlore.dev> <9722.patch.9637c9c1941c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9722#discussion_r186413030
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -108,6 +108,10 @@ for o in $(cat /proc/cmdline); do
>          boot.panic_on_fail|stage1panic=1)
>              panicOnFail=1
>              ;;
> +        boot.iso=*)

both variants are acceptable for me.
