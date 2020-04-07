From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timezonemap: init at 0.4.5
Date: Tue, 07 Apr 2020 03:34:31 +0000
Message-ID: <84545.rc404515692@nixpkgs.nixlore.dev>
In-Reply-To: <84545.patch.903f310795b5@nixpkgs.nixlore.dev>
References: <84545@nixpkgs.nixlore.dev> <84545.patch.903f310795b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84545#discussion_r404515692
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/timezonemap/default.nix b/pkgs/development/libraries/timezonemap/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, autoreconfHook
> +, fetchbzr
> +, pkgconfig
> +, gtk3
> +, glib
> +, file
> +, gobject-introspection
> +, json_glib

```suggestion
, json-glib
```

`json_glib` is an alias to `json-glib`.
