From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mikutter: new package
Date: Sat, 20 May 2017 11:29:36 +0000
Message-ID: <25852.rc117607762@nixpkgs.nixlore.dev>
In-Reply-To: <25852.patch.e3c2adef7772@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev> <25852.patch.e3c2adef7772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852#discussion_r117607762
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/shell.nix b/pkgs/applications/networking/instant-messengers/mikutter/shell.nix
> @@ -0,0 +1,26 @@
> [...]
> +    bundler
> +    pkgconfig
> +    ruby
> +    gdk_pixbuf
> +    gtk2
> +    xorg.libXdmcp
> +    pcre
> +    pthread_stubs

I think this file needs to be revisited now, as I have removed `pthread_stubs`.
