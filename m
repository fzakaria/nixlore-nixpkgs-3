From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-desktop: init at 4.4.0
Date: Mon, 20 Jan 2020 00:38:05 +0000
Message-ID: <78060.rc368337552@nixpkgs.nixlore.dev>
In-Reply-To: <78060.patch.e105a952c23e@nixpkgs.nixlore.dev>
References: <78060@nixpkgs.nixlore.dev> <78060.patch.e105a952c23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78060#discussion_r368337552
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    sha256 = "17hb8gkb9pfj56ckva5g4x83yvmdv7hvpidxjsdf79dw6pabr5rg";
> +  };
> +
> +  buildInputs = [
> +    gdk-pixbuf
> +    gtk3
> +    pulseaudio
> +    xkeyboard_config

I was wondering if there was a hardcoded path here like in https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/xkb.patch but they do https://github.com/linuxmint/cinnamon-desktop/search?q=xkb_base&unscoped_q=xkb_base which is great for NixOS
