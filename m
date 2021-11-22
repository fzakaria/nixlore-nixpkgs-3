From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] plasma-hud: init at 19.10.1
Date: Mon, 22 Nov 2021 14:06:07 +0000
Message-ID: <74085.rc754309792@nixpkgs.nixlore.dev>
In-Reply-To: <74085.patch.71bd36eb8d7c@nixpkgs.nixlore.dev>
References: <74085@nixpkgs.nixlore.dev> <74085.patch.71bd36eb8d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74085#discussion_r754309792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    dbus-python
> +    setproctitle
> +    xlib
> +    pygobject3
> +    gobject-introspection
> +  ];
> +  format = "other";
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
