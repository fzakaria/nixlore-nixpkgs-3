From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:42:44 +0000
Message-ID: <513364.rc3408649436@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.db75c58fe818@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.db75c58fe818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408649436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613214244.-k0vvTYtoz6-te8UaVBUu9CYCpr631gGUo2-Y_sQ5iI@z>

> diff --git a/pkgs/by-name/me/mesaflash/package.nix b/pkgs/by-name/me/mesaflash/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "LinuxCNC";
> +    repo = "mesaflash";
> +    rev = "26bdc39f250db327237828f4c54ff2943f1193f9";
> +    hash = "sha256-Wu9FisTH5+eDGiyyJuLkwZ0iL30lGmYT0I4KKRjHieQ=";
> +    # The latest release doesn't work with the 7i76EU
> +    #rev = "release/${finalAttrs.version}";
> +    #hash = "sha256-Q3C1UD71BesntMisf0kttSPAQG58FmPxlAflGZNrWB0=";

```suggestion
```
