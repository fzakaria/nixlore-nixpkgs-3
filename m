From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easystroke: init at unstable-2016-07-05
Date: Mon, 17 Dec 2018 18:36:26 +0000
Message-ID: <52424.rc242266143@nixpkgs.nixlore.dev>
In-Reply-To: <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
References: <52424@nixpkgs.nixlore.dev> <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52424#discussion_r242266143
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    repo = "easystroke";
> +    rev = "f7c1614004e9c518bd4f6f4b3a2ddaf23911a5ef";
> +    sha256 = "0map8zbnq993gchgw97blf085cbslry2sa3z4ambdcwbl0r9rd6x";
> +  };
> +
> +  nativeBuildInputs = [ help2man pkgconfig wrapGAppsHook ];
> +  buildInputs = [
> +    boost dbus-glib gnome3.defaultIconTheme gnome3.gtkmm intltool

`intltool` belongs to `nativeBuildInputs`
