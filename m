From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add presentation app Spice Up
Date: Sat, 03 Feb 2018 03:13:04 +0000
Message-ID: <34546.rc165803161@nixpkgs.nixlore.dev>
In-Reply-To: <34546.patch.8a7fd9d41f06@nixpkgs.nixlore.dev>
References: <34546@nixpkgs.nixlore.dev> <34546.patch.8a7fd9d41f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34546#discussion_r165803161
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/spice-up/default.nix b/pkgs/applications/office/spice-up/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    intltool
> +    pkgconfig
> +    wrapGAppsHook
> +    vala
> +    cmake

`cmake` should be used along with `ninja` for faster builds.
