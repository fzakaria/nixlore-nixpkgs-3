From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ckb-next: from 0.2.9 0 -> 0.3.1
Date: Mon, 01 Oct 2018 19:41:51 +0000
Message-ID: <47597.rc221731813@nixpkgs.nixlore.dev>
In-Reply-To: <47597.patch.4237e140f626@nixpkgs.nixlore.dev>
References: <47597@nixpkgs.nixlore.dev> <47597.patch.4237e140f626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47597#discussion_r221731813
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb/default.nix b/pkgs/tools/misc/ckb/default.nix
> @@ -1,47 +1,54 @@
> [...]
>    patches = [
> -    ./ckb-animations-location.patch
>      (substituteAll {
>        name = "ckb-modprobe.patch";
>        src = ./ckb-modprobe.patch;
>        inherit kmod;
>      })
> +    ./daemon.patch

Are you able to document these patches and submit them upstream if possible?
