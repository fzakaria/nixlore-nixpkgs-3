From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-9p: init
Date: Sat, 21 Dec 2019 00:33:50 +0000
Message-ID: <76117.rc360615415@nixpkgs.nixlore.dev>
In-Reply-To: <76117.r335574942@nixpkgs.nixlore.dev>
References: <76117@nixpkgs.nixlore.dev> <76117.r335574942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76117#discussion_r360615415
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rust-9p/default.nix b/pkgs/servers/rust-9p/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "0mhmr1912z5nyfpcvhnlgb3v67a5n7i2n9l5abi05sfqffqssi79";
> +  };
> +
> +  sourceRoot = "source/example/unpfs";
> +
> +  cargoSha256 = "1d33nwj3i333a6ji3r3037mgg553lc3wsawm0pz13kbvhjf336i8";
> +
> +  RUSTC_BOOTSTRAP=1;

```suggestion
  RUSTC_BOOTSTRAP = 1;
```
