From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Mon, 14 Dec 2026 11:45:24 +0000
Message-ID: <592161.rc4912453751@nixpkgs.nixlore.dev>
In-Reply-To: <592161.patch.021b389cf419@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev> <592161.patch.021b389cf419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#discussion_r4912453751
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214114524.pWqTcIOPGTEEnB8gtavvPJJdbrklwpz-NMRf0rtr6Ug@z>

> diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
> @@ -83,21 +25,21 @@ let
> [...]
> +    hash = "sha256-SnZjhi7gXH+e8uI2DIKjLw7qwJN3vVailJSMU3hqxck=";
>    };
>  
>    pnpmDeps = fetchPnpmDeps {
>      pname = "element";
>      inherit (finalAttrs) version src;
>      inherit pnpm;
>      fetcherVersion = 4;

```suggestion
    fetcherVersion = 5;
```
