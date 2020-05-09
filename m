From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: init at 0.6.3
Date: Sat, 09 May 2020 18:13:55 +0000
Message-ID: <86495.rc422528004@nixpkgs.nixlore.dev>
In-Reply-To: <86495.patch.6f460a74a175@nixpkgs.nixlore.dev>
References: <86495@nixpkgs.nixlore.dev> <86495.patch.6f460a74a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86495#discussion_r422528004
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    libXi
> +    libnotify
> +    openssl
> +    xdotool
> +  ];
> +
> +  cargoBuildFlags = [ "--locked" ];
> +

Builds without this just fine for me. Is there a reason this is necessary? Otherwise:

```suggestion
```
