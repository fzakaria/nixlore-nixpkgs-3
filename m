From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 10:23:31 +0000
Message-ID: <85542.rc410871784@nixpkgs.nixlore.dev>
In-Reply-To: <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410871784
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -0,0 +1,133 @@
> [...]
> +    description = "A minimal build of Rust";
> +    longDescription = ''
> +      A minimal build of Rust, built from source using mrustc.
> +      This is useful for bootstrapping the main Rust compiler without
> +      an initial binary toolchain download.
> +    '';
> +    maintainers = with maintainers; [ progval ];
> +    license = [ licenses.mit licenses.asl20 ];

```
license = with licenses; [ mit asl20 ];
```
