From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 22:55:06 +0000
Message-ID: <88767.rc430751369@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.214dec376ef0@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.214dec376ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430751369
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +      phoc = phoc;
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkgconfig

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
