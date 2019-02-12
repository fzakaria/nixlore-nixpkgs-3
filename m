From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Tue, 12 Feb 2019 18:47:36 +0000
Message-ID: <53120.rc256094785@nixpkgs.nixlore.dev>
In-Reply-To: <53120.patch.086a805fbfca@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev> <53120.patch.086a805fbfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#discussion_r256094785
X-GitHub-Login: wkral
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

This appears to be a repetition of the first line in this list.
```suggestion
```
