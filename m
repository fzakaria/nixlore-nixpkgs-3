From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespot: init a 0.1.1
Date: Mon, 27 Apr 2020 10:24:37 +0000
Message-ID: <86105.rc415693504@nixpkgs.nixlore.dev>
In-Reply-To: <86105.patch.031a1e6c8aa2@nixpkgs.nixlore.dev>
References: <86105@nixpkgs.nixlore.dev> <86105.patch.031a1e6c8aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86105#discussion_r415693504
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/librespot.nix b/nixos/modules/services/audio/librespot.nix
> @@ -0,0 +1,205 @@
> [...]
> +
> +      cache = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = "Path to a directory where files will be cached.";
> +      };
> +
> +      disable-audio-cache = mkOption {

These options should be `camelCased`.
