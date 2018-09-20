From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Thu, 20 Sep 2018 21:40:58 +0000
Message-ID: <47059.rc219326608@nixpkgs.nixlore.dev>
In-Reply-To: <47059.patch.538d1a0e0e51@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev> <47059.patch.538d1a0e0e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#discussion_r219326608
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix b/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postPatch = "patchShebangs /build/source/meson/nmh.sh";
> +
> +  meta = with stdenv.lib; {
> +    description = "KDE Connect implementation for Gnome Shell";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ etu ];
> +    homepage = https://extensions.gnome.org/extension/1319/gsconnect/;

The extension page points to https://github.com/andyholmes/gnome-shell-extension-gsconnect/wiki as a homepage.
