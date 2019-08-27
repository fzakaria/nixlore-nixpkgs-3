From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 27 Aug 2019 21:10:42 +0000
Message-ID: <67576.rc318298548@nixpkgs.nixlore.dev>
In-Reply-To: <67576.rc318242640@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.rc318242640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r318298548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -1,36 +1,157 @@
> [...]
> -  propagatedBuildInputs = [ gegl ]; # needed by gimp-2.0.pc
> +  nativeBuildInputs = [
> +    pkgconfig
> +    meson
> +    ninja
> +    intltool
> +    gettext
> +    appstream-glib

Hopefully fixed in https://github.com/NixOS/nixpkgs/pull/67584.
