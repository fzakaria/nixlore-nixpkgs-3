From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Mon, 14 Dec 2026 11:45:10 +0000
Message-ID: <592161.rc4912451067@nixpkgs.nixlore.dev>
In-Reply-To: <592161.patch.3caaa8224944@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev> <592161.patch.3caaa8224944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#discussion_r4912451067
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214114510.0lf8IF8xN2IO_ApUODl7-6vifMORumpXI1jUO3W9fxM@z>

> diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
> @@ -5,7 +5,6 @@
>    jq,
>    nodejs,
>    jitsi-meet,
> -  element-call,
>    fetchPnpmDeps,
>    pnpm_11,

```suggestion
  pnpm_12,
```
