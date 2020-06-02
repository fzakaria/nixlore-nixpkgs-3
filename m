From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 02 Jun 2020 00:06:48 +0000
Message-ID: <88767.rc433551762@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433551762
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1007kxap87h1bi79sz45lfb478d93pq0676cr5rnhbanljm1n28n";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkgconfig

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
