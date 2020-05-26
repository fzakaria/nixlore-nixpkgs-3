From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 22:52:50 +0000
Message-ID: <88767.rc430750536@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.214dec376ef0@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.214dec376ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430750536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    gcr
> +    networkmanager
> +    elogind
> +    polkit
> +    gnome3.gnome-control-center
> +    gnome3.gnome-desktop
> +    gnome3.gnome-session
> +    # https://gitlab.alpinelinux.org/alpine/aports/-/issues/11502

The issue itself says gnome-shell is not necessary.
