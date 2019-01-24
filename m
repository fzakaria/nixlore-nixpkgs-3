From: "buffet" <buffet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grim: init at 1.0
Date: Thu, 24 Jan 2019 14:59:28 +0000
Message-ID: <54498.rc250639136@nixpkgs.nixlore.dev>
In-Reply-To: <54498.rc250309335@nixpkgs.nixlore.dev>
References: <54498@nixpkgs.nixlore.dev> <54498.rc250309335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54498#discussion_r250639136
X-GitHub-Login: buffet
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

Done!
