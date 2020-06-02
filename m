From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 02 Jun 2020 00:20:08 +0000
Message-ID: <88767.rc433555384@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc430751369@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc430751369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433555384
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

Does not seem to be resolved here.
