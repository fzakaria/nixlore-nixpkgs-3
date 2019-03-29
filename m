From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Fri, 29 Mar 2019 12:57:00 +0000
Message-ID: <44505.rc270396622@nixpkgs.nixlore.dev>
In-Reply-To: <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev> <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#discussion_r270396622
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad
> +    hicolor-icon-theme gnome3.adwaita-icon-theme
> +  ];
> +
> +  nativeBuildInputs = [
> +    gtk3
> +    python3
> +    gobjectIntrospection # populate GI_TYPELIB_PATH

```suggestion
    gobject-introspection # populate GI_TYPELIB_PATH
```
