From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lappverk: init at 0.1.0
Date: Mon, 29 Dec 2025 09:47:58 +0000
Message-ID: <474975.rc2650588872@nixpkgs.nixlore.dev>
In-Reply-To: <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
References: <474975@nixpkgs.nixlore.dev> <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474975#discussion_r2650588872
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251229094758.7mUeMq6gCbwieV4_7Wo1dtCSm-C5jZaBPkBy1zF24Wk@z>

> diff --git a/pkgs/by-name/la/lappverk/package.nix b/pkgs/by-name/la/lappverk/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    openssl
> +    zlib
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  meta = {
> +    description = "Lappverk is a tool for modifying other people's software";

```suggestion
    description = "Tool for modifying other people's software";
```
