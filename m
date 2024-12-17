From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Tue, 17 Dec 2024 10:55:04 +0000
Message-ID: <363124.rc1888315500@nixpkgs.nixlore.dev>
In-Reply-To: <363124.patch.7f87bcb87498@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.patch.7f87bcb87498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1888315500
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20241217105504.fQuzHg7tkzm0akWopzib97ieDPVyRLMxO_jgJc_aiY0@z>

> diff --git a/pkgs/by-name/qs/qsp/package.nix b/pkgs/by-name/qs/qsp/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +  buildInputs = [ oniguruma ];
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

This should be set by default
```suggestion
```
