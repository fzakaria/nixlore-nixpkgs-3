From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-tour: init at 0.0.1
Date: Sun, 23 Feb 2020 00:27:04 +0000
Message-ID: <80323.rc382952542@nixpkgs.nixlore.dev>
In-Reply-To: <80323.patch.50ad33cd0208@nixpkgs.nixlore.dev>
References: <80323@nixpkgs.nixlore.dev> <80323.patch.50ad33cd0208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80323#discussion_r382952542
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-tour/default.nix b/pkgs/desktops/gnome-3/core/gnome-tour/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  #   };
> +  # };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://gitlab.gnome.org/GNOME/gnome-tour";
> +    description = "GNOME Greeter & Tour";
> +    maintainers = gnome3.maintainers;
> +    license = licenses.gpl3;

https://gitlab.gnome.org/GNOME/gnome-tour/blob/5dc5ec9d47ab739ff1f2a5c1a732aa7e5483e400/data/org.gnome.Tour.metainfo.xml.in.in#L6

```suggestion
    license = licenses.gpl3Plus;
```
