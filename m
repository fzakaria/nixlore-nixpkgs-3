From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: 5.50 -> 5.52
Date: Wed, 04 Dec 2019 19:37:03 +0000
Message-ID: <74995.rc353942359@nixpkgs.nixlore.dev>
In-Reply-To: <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
References: <74995@nixpkgs.nixlore.dev> <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74995#discussion_r353942359
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -1,49 +1,36 @@
> [...]
> -    dbus-python pygobject2 pygobject3 recursivePthLoader
> +    dbus-python pygobject3 recursivePthLoader
>    ];
>  
>    buildInputs = [
>      dbus glib alsaLib python3 python3.pkgs.wrapPython
> -    readline udev libical
> +    readline udev libical json_c

Same here.
