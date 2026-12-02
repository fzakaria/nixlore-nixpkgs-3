From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.4
Date: Wed, 02 Dec 2026 12:17:24 +0000
Message-ID: <550225.rc4769371395@nixpkgs.nixlore.dev>
In-Reply-To: <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev> <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#discussion_r4769371395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202121724.gXeuHUfLCE7Dj6bJ9rzJTqqG8juxDAaV5PGxzLvijE4@z>

> diff --git a/pkgs/by-name/hb/hbkit/package.nix b/pkgs/by-name/hb/hbkit/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # library search path here, so point it straight at the store path.
> +  liblz4 = "${lz4.lib}/lib/liblz4${stdenv.hostPlatform.extensions.sharedLibrary}";
> +in
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "hbkit";
> +  version = "0.5.3";
> +  pyproject = true;
> +  __structuredAttrs = true;

```suggestion
```
