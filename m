From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] charles: init at 4.2.6
Date: Sat, 14 Jul 2018 05:21:25 +0000
Message-ID: <43502.rc202506472@nixpkgs.nixlore.dev>
In-Reply-To: <43502.rc202505475@nixpkgs.nixlore.dev>
References: <43502@nixpkgs.nixlore.dev> <43502.rc202505475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43502#discussion_r202506472
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    EOF
> +
> +    chmod +x $out/bin/charles
> +
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +
> +    for dim in 16x16 32x32 64x64 128x128 256x256 512x512; do

My bad, I did not go through the details much, copied this from [AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=charles). I'll clean it up right away.
