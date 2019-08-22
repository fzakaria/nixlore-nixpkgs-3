From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk-vnc:_0.9.0_=E2=86=92_1.0.0?=
Date: Thu, 22 Aug 2019 21:06:07 +0000
Message-ID: <67255.rc316885123@nixpkgs.nixlore.dev>
In-Reply-To: <67255.patch.d63ebd4119a4@nixpkgs.nixlore.dev>
References: <67255@nixpkgs.nixlore.dev> <67255.patch.d63ebd4119a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67255#discussion_r316885123
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gtk-vnc/default.nix b/pkgs/tools/admin/gtk-vnc/default.nix
> @@ -1,29 +1,59 @@
> [...]
> +    glib
> +    libgcrypt
> +    cyrus_sasl
> +    libpulseaudio
> +    gtk3
>    ];
>  
>    passthru = {

`pname` for `packageName`?
