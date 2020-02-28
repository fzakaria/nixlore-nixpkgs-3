From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock-effects: init at 1.6.0
Date: Fri, 28 Feb 2020 22:09:07 +0000
Message-ID: <81306.rc385945253@nixpkgs.nixlore.dev>
In-Reply-To: <81306.patch.a80f8d47dc2f@nixpkgs.nixlore.dev>
References: <81306@nixpkgs.nixlore.dev> <81306.patch.a80f8d47dc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81306#discussion_r385945253
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
> @@ -0,0 +1,34 @@
> [...]
> +  mesonFlags = [
> +    "-Dpam=enabled" "-Dgdk-pixbuf=enabled" "-Dman-pages=enabled"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Screen locker with effects for Wayland";
> +    longDescription = ''
> +      swaylock-effects is a screen locking utility with built-in screenshots and image manipulation effects for Wayland compositors.

```suggestion
      swaylock-effects is a screen locking utility with built-in screenshots
      and image manipulation effects for Wayland compositors.
```
