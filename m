From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Tue, 30 Oct 2018 20:13:07 +0000
Message-ID: <47059.rc229468088@nixpkgs.nixlore.dev>
In-Reply-To: <47059.patch.3a16083fe077@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev> <47059.patch.3a16083fe077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#discussion_r229468088
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/nautilus-python/default.nix b/pkgs/desktops/gnome-3/misc/nautilus-python/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "GNOME";
> +    repo = "nautilus-python";
> +    rev = "44224fac32d2d5284956b55ecd884fdfcb1bec4e";
> +    sha256 = "1473kr1zm2cm8pxg1nhp6j27yh7i1q5qgz6g6lb57kvj7sf5vl8f";
> +  };
> +
> +  nativeBuildInputs = [
> +    automake autoconf libtool pkgconfig which gnome-common gtk-doc

Fetching from gnome mirror will also allow us to get rid of autotools stuff.
