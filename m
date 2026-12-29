From: "xfnw" <xfnw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretls: drop
Date: Tue, 29 Dec 2026 01:42:27 +0000
Message-ID: <608741.rc5080862753@nixpkgs.nixlore.dev>
In-Reply-To: <608741.patch.b8c97223e32e@nixpkgs.nixlore.dev>
References: <608741@nixpkgs.nixlore.dev> <608741.patch.b8c97223e32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608741#discussion_r5080862753
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229014227.bxngJ53qON0q-_kEL_OdAslXMl7-jA8LlmCAVXeT-Us@z>

> diff --git a/pkgs/by-name/ca/catgirl/package.nix b/pkgs/by-name/ca/catgirl/package.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>    ];
>    buildInputs = [
> -    libretls
> +    libressl
>      openssl

```suggestion
```
openssl was only needed here because libretls used it
