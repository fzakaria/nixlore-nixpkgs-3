From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire-ml: init at 0.1.0
Date: Sun, 29 Nov 2020 00:47:32 +0000
Message-ID: <71513.rc532124865@nixpkgs.nixlore.dev>
In-Reply-To: <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
References: <71513@nixpkgs.nixlore.dev> <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71513#discussion_r532124865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire-ml/default.nix b/pkgs/development/libraries/arrayfire-ml/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "arrayfire-ml";
> +    rev = "fde97a5bf157936c8d904d0c857c6cb3275ee527";
> +    sha256 = "0ij6g36zcxqgcyhcy28ycg7jf1hgw4p9hv5l3jmkzis0yqnxm346";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
