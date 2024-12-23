From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Mon, 23 Dec 2024 11:02:45 +0000
Message-ID: <363124.rc1895615650@nixpkgs.nixlore.dev>
In-Reply-To: <363124.patch.ecf6d4452ba4@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.patch.ecf6d4452ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1895615650
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20241223110245.W0j66AmdvaQ3SUHwHcwTCRwQYLf6qNHTajxW305A6eM@z>

> diff --git a/pkgs/by-name/qs/qsp/package.nix b/pkgs/by-name/qs/qsp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "qsp";
> +  version = "0-unstable-2024-11-27";
> +  src = fetchFromGitHub {
> +    owner = "QSPFoundation";
> +    repo = "qsp";
> +    rev = "f6ede7f8756e49604de056fcbdfe99fa4abd4812";
> +    sha256 = "MoNam2IFnLpk02tKp+lkl4l+mBiaWNPhFc3/n4zUHcw=";

```suggestion
    hash = "sha256-MoNam2IFnLpk02tKp+lkl4l+mBiaWNPhFc3/n4zUHcw=";
```
