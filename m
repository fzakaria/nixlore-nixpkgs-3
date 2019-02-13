From: "ptrhlm" <ptrhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 13 Feb 2019 11:50:51 +0000
Message-ID: <53120.rc256361537@nixpkgs.nixlore.dev>
In-Reply-To: <53120.rc256094785@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev> <53120.rc256094785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#discussion_r256361537
X-GitHub-Login: ptrhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
> @@ -102,7 +102,8 @@ in
>        "VBoxNetNAT"
>        "VBoxSDL"
>        "VBoxVolInfo"
> -      "VirtualBox"
> +      "VirtualBoxVM"
> +      "VBoxHeadless"

Thanks for pointing out. Fixed
