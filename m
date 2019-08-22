From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-hexgl: init at unstable-2019-08-21
Date: Thu, 22 Aug 2019 00:00:17 +0000
Message-ID: <67222.rc316449573@nixpkgs.nixlore.dev>
In-Reply-To: <67222.patch.144ac2bd16d8@nixpkgs.nixlore.dev>
References: <67222@nixpkgs.nixlore.dev> <67222.patch.144ac2bd16d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67222#discussion_r316449573
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gthree/default.nix b/pkgs/development/libraries/gthree/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  mesonFlags = [
> +    "-Dgtk_doc=true"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Gthree port of HexGL";

```suggestion
    description = "GObject/Gtk port of three.js ";
```

or

```suggestion
    description = "Port of three.js to GObject and Gtk3";
```
