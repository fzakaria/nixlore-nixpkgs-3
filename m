From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 23:05:08 +0000
Message-ID: <42325.rc197302087@nixpkgs.nixlore.dev>
In-Reply-To: <42325.rc197260950@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.rc197260950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197302087
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amtk/default.nix b/pkgs/development/libraries/amtk/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkgconfig
> +  ];
> +
> +  buildInputs = [
> +    dbus.daemon
> +    gnome3.gtk.dev

That's what I found when looking for the missing file using `nix-locate`
