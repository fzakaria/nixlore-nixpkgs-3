From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: init at 4.4.1
Date: Sun, 19 Jan 2020 01:28:14 +0000
Message-ID: <77979.rc368258551@nixpkgs.nixlore.dev>
In-Reply-To: <77979.rc368258388@nixpkgs.nixlore.dev>
References: <77979@nixpkgs.nixlore.dev> <77979.rc368258388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368258551
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ]; # TODO: https://github.com/NixOS/nixpkgs/issues/36468
> +
> +  buildInputs = [
> +    glib
> +    gtk3
> +    libnotify
> +    cinnamon-desktop

Oh yes :sweat_smile:
