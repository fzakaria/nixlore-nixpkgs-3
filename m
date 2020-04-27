From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Mon, 27 Apr 2020 20:39:58 +0000
Message-ID: <84160.rc416132268@nixpkgs.nixlore.dev>
In-Reply-To: <84160.rc416116068@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev> <84160.rc416116068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#discussion_r416132268
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/quaternion/default.nix b/pkgs/applications/networking/instant-messengers/quaternion/default.nix
> @@ -1,46 +1,47 @@
> [...]
> +  buildInputs = [
> +    qtbase
> +    qtmultimedia
> +    qtquickcontrols
> +    qtquickcontrols2
> +    qtkeychain
> +    libquotient
> +    gnome3.libsecret

we should change this, since `gnome3.libsecret` is now an alias of `libsecret` (moved to all-packages.nix)
