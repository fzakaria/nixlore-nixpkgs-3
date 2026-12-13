From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evelens: init at 1.5.5
Date: Sun, 13 Dec 2026 17:37:21 +0000
Message-ID: <601820.rc4905314017@nixpkgs.nixlore.dev>
In-Reply-To: <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
References: <601820@nixpkgs.nixlore.dev> <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601820#discussion_r4905314017
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213173721.Xo2uyHfJxGFooN6CbcWunc-f3oPjkqodF3fqXWKEA8I@z>

> diff --git a/pkgs/by-name/ev/evelens/package.nix b/pkgs/by-name/ev/evelens/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  libx11,
> +  libxcursor,
> +  libxi,
> +  libxrandr,
> +  nix-update-script,
> +  testers,
> +  xvfb-run,
> +  inter,

```suggestion
  lib,
  stdenv,
  coreutils,
  buildDotnetModule,
  fetchFromGitHub,
  dotnetCorePackages,
  makeWrapper,
  copyDesktopItems,
  makeDesktopItem,
  fontconfig,
  glib,
  libGL,
  nix-update-script,
  testers,
  xvfb-run,
  inter,
```
