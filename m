From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Wed, 11 Dec 2019 10:32:45 +0000
Message-ID: <75472.rc356518187@nixpkgs.nixlore.dev>
In-Reply-To: <75472.patch.374d587e73f6@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev> <75472.patch.374d587e73f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#discussion_r356518187
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/snippetpixie/default.nix b/pkgs/tools/text/snippetpixie/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  sqlite,
> +  at-spi2-atk,
> +  at-spi2-core,
> +  dbus,
> +  ibus,
> +  json-glib,
> +  pantheon
> +  }:

```suggestion
}:
```
