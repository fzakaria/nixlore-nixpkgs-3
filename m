From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-wlr: init at 0.1.0
Date: Wed, 01 Apr 2020 08:44:17 +0000
Message-ID: <83485.rc401450850@nixpkgs.nixlore.dev>
In-Reply-To: <83485.patch.b57e94e5b18d@nixpkgs.nixlore.dev>
References: <83485@nixpkgs.nixlore.dev> <83485.patch.b57e94e5b18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83485#discussion_r401450850
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-wlr/default.nix b/pkgs/development/libraries/xdg-desktop-portal-wlr/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "0k73nyd9z25ph4pc4vpa3xsd49b783qfk1dxqk20bgyg1ln54b81";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig wayland-protocols ];
> +  buildInputs = [ pipewire wayland elogind systemd libdrm ];
> +
> +  meta = with stdenv.lib; {
> +    description = "xdg-desktop-portal backend for wlroots";

homepage?
