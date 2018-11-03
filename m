From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: provide user feedback when nixos install begins.
Date: Sat, 03 Nov 2018 13:32:05 +0000
Message-ID: <49688.rc230555196@nixpkgs.nixlore.dev>
In-Reply-To: <49688.patch.c26a016c8886@nixpkgs.nixlore.dev>
References: <49688@nixpkgs.nixlore.dev> <49688.patch.c26a016c8886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49688#discussion_r230555196
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -101,6 +101,7 @@ fi
>  # Set the system profile to point to the configuration. TODO: combine
>  # this with the previous step once we have a nix-env replacement with
>  # a progress bar.
> +echo "installing system..."

Mhm this might be not required since the download already happen in `nix build` above?
