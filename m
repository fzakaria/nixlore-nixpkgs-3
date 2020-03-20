From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Fri, 20 Mar 2020 23:25:49 +0000
Message-ID: <81079.rc395930329@nixpkgs.nixlore.dev>
In-Reply-To: <81079.patch.87c5830367c6@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.patch.87c5830367c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r395930329
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/default.nix b/pkgs/desktops/gnome-3/extensions/text-translator/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A text translator extension for GNOME Shell";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ ericdallo ];
> +    platforms = gnome3.gnome-shell.meta.platforms;
> +    homepage = https://github.com/gufoe/text-translator;

```suggestion
    homepage = "https://github.com/gufoe/text-translator";
```
