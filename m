From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add armv7a-linux system
Date: Thu, 06 Dec 2018 17:57:29 +0000
Message-ID: <51628.rc239552743@nixpkgs.nixlore.dev>
In-Reply-To: <51628.patch.3168e858336e@nixpkgs.nixlore.dev>
References: <51628@nixpkgs.nixlore.dev> <51628.patch.3168e858336e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51628#discussion_r239552743
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -13,6 +13,7 @@
>        "x86_64-linux" = import ./bootstrap-files/x86_64.nix;
>        "armv5tel-linux" = import ./bootstrap-files/armv5tel.nix;
>        "armv6l-linux" = import ./bootstrap-files/armv6l.nix;
> +      "armv7a-linux" = import ./bootstrap-files/armv7l.nix;

I think this would also require the bootstrap tarball in question.
