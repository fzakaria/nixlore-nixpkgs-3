From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-desktop: init at 4.4.0
Date: Mon, 20 Jan 2020 00:57:08 +0000
Message-ID: <78060.rc368339141@nixpkgs.nixlore.dev>
In-Reply-To: <78060.rc368337552@nixpkgs.nixlore.dev>
References: <78060@nixpkgs.nixlore.dev> <78060.rc368337552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78060#discussion_r368339141
X-GitHub-Login: mkg20001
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

Nice
