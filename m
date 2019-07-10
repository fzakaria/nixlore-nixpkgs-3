From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtutilities: init at 5.13.0
Date: Wed, 10 Jul 2019 15:27:22 +0000
Message-ID: <64570.rc302129615@nixpkgs.nixlore.dev>
In-Reply-To: <64570.patch.8fe76701fd44@nixpkgs.nixlore.dev>
References: <64570@nixpkgs.nixlore.dev> <64570.patch.8fe76701fd44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64570#discussion_r302129615
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtutilities/default.nix b/pkgs/development/libraries/qtutilities/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "03drxwpr3xdh4hm8pkd5mhjs0mzhz6634ldyq78pml39ciqm51nl";
> +  };
> +
> +  buildInputs = [ qt5.qtbase cpp-utilities ];
> +  nativeBuildInputs = [ cmake qt5.qttools ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/Martchus/${pname}";

```suggestion
    homepage = "https://github.com/Martchus/qtutilities";
```
See also: https://github.com/NixOS/nixpkgs/pull/64453#pullrequestreview-259237998
