From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qreactor: update and rename to qt-reactor 0.6.1
Date: Tue, 29 Dec 2026 22:04:21 +0000
Message-ID: <609126.rc5091670063@nixpkgs.nixlore.dev>
In-Reply-To: <609126.patch.999455265d94@nixpkgs.nixlore.dev>
References: <609126@nixpkgs.nixlore.dev> <609126.patch.999455265d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609126#discussion_r5091670063
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229220421.yqTfjJvpfUmYKKcF-_hmubR-1GX4dHmWNe7fDgUQigc@z>

> diff --git a/pkgs/development/python-modules/qt-reactor/default.nix b/pkgs/development/python-modules/qt-reactor/default.nix
> @@ -7,16 +7,16 @@
> [...]
>    format = "setuptools";
>  
>    src = fetchFromGitHub {
>      owner = "frmdstryr";
>      repo = "qt-reactor";
> -    rev = "364b3f561fb0d4d3938404d869baa4db7a982bf0";
> -    hash = "sha256-MG257WMa0eUsdOM42PeWpEF/i5xCIcGhNug7Cx6PZdk=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
