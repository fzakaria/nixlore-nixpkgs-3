From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Wed, 27 Feb 2019 03:46:01 +0000
Message-ID: <56428.rc260583258@nixpkgs.nixlore.dev>
In-Reply-To: <56428.patch.527d23657826@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.patch.527d23657826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r260583258
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/ping/default.nix b/pkgs/development/web/ping/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pantheon.vala
> +    pkgconfig
> +    python3
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    gtk3

```suggestion
    glib
    gtk3
```
