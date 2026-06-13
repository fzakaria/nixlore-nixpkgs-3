From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:42:56 +0000
Message-ID: <513364.rc3408649666@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.db75c58fe818@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.db75c58fe818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408649666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613214256.xNNUZcIf2bWMPNw9l2-k3lK0MfQjoB_kd7FcTrj5KEQ@z>

> diff --git a/pkgs/by-name/me/mesaflash/package.nix b/pkgs/by-name/me/mesaflash/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pkg-config,
> +  libmd,
> +  pciutils,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  pname = "mesaflash";

```suggestion
  pname = "mesaflash";
  # The latest release doesn't work with the 7i76EU
```
