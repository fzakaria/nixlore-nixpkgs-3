From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dprint-plugins: update plugins and build from source
Date: Sun, 20 Dec 2026 13:46:35 +0000
Message-ID: <604954.rc4993236669@nixpkgs.nixlore.dev>
In-Reply-To: <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev> <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954#discussion_r4993236669
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134635.d0gOWdSooZS7hKFm_2Mn3FM2E-bqGRxaDheyQoQepEU@z>

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -2,10 +2,35 @@
> [...]
>    fetchurl,
>    stdenv,
> +  fetchFromGitHub,
> +  rustPlatform,
>    dprint,
>    writableTmpDirAsHomeHook,
> +  callPackage,
> +  lld,

```suggestion
```

See https://github.com/NixOS/nixpkgs/pull/604954/changes#r4993233431.
