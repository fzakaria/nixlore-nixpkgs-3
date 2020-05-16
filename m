From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glpaper: init at unstable-2020-03-30
Date: Sat, 16 May 2020 20:05:50 +0000
Message-ID: <87953.rc426186459@nixpkgs.nixlore.dev>
In-Reply-To: <87953.patch.221e5eba4711@nixpkgs.nixlore.dev>
References: <87953@nixpkgs.nixlore.dev> <87953.patch.221e5eba4711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87953#discussion_r426186459
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glpaper/default.nix b/pkgs/development/tools/glpaper/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ wayland wayland-protocols wlroots libX11 libGL ];
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "Wallpaper program for wlroots based Wayland compositors such as sway that allows you to render glsl shaders as your wallpaper";
> +    homepage = "https://hg.sr.ht/~scoopta/glpaper";
> +    license = licenses.gpl3Plus;
> +    platforms   = platforms.linux;

```suggestion
    platforms = platforms.linux;
```
