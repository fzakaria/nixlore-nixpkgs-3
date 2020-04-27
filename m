From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Mon, 27 Apr 2020 02:57:40 +0000
Message-ID: <82694.rc415476066@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc415439195@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc415439195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r415476066
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -217,6 +217,7 @@ mapAliases ({
>    keymon = throw "keymon has been removed from nixpkgs, as it's abandoned and archived."; # 2019-12-10
>    kvm = qemu_kvm; # added 2018-04-25
>    latinmodern-math = lmmath;
> +  ldc2 = ldc; # added 2020-04-18

Done in 71fe24e
