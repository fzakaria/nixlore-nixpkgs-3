From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 10 Jun 2021 19:06:14 +0000
Message-ID: <63097.rc649450358@nixpkgs.nixlore.dev>
In-Reply-To: <63097.patch.3c83ba9e1352@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.patch.3c83ba9e1352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r649450358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fizz/default.nix b/pkgs/development/libraries/fizz/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    libsodium
> +    openssl
> +    zlib
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "C++14 implementation of the TLS-1.3 standard";
> +    homepage = https://github.com/facebookincubator/fizz;

```suggestion
    homepage = "https://github.com/facebookincubator/fizz";
```
