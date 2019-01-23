From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grim: init at 1.0
Date: Wed, 23 Jan 2019 18:06:49 +0000
Message-ID: <54498.rc250309335@nixpkgs.nixlore.dev>
In-Reply-To: <54498.patch.05915b065bc9@nixpkgs.nixlore.dev>
References: <54498@nixpkgs.nixlore.dev> <54498.patch.05915b065bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54498#discussion_r250309335
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grim/default.nix b/pkgs/tools/graphics/grim/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    cairo
> +    libjpeg
> +    meson
> +    ninja
> +    pkgconfig

meson, ninja and pkg-config should be nativeBuildInputs
