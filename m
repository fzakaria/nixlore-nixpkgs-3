From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Mon, 14 Dec 2026 11:44:32 +0000
Message-ID: <592161.rc4912443852@nixpkgs.nixlore.dev>
In-Reply-To: <592161.patch.5b842e151834@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev> <592161.patch.5b842e151834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#discussion_r4912443852
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214114432.RJhEfkY5WtqEj1pBai4hb8zBNrz9z61WrvxFWOhn758@z>

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ;
>      inherit pnpm;
>      fetcherVersion = 4;

```suggestion
    fetcherVersion = 5;
```
