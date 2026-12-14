From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Mon, 14 Dec 2026 11:45:16 +0000
Message-ID: <592161.rc4912452294@nixpkgs.nixlore.dev>
In-Reply-To: <592161.patch.3caaa8224944@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev> <592161.patch.3caaa8224944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#discussion_r4912452294
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214114516.vi_Oks2wYA0LIQDZjYJfgWsjVeybigFLsqyS7VojGhM@z>

> diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
> @@ -14,63 +13,6 @@
>  
>  let
>    pnpm = pnpm_11;

```suggestion
  pnpm = pnpm_12;
```
