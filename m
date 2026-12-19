From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.panel: 1.10.0 -> 1.11.2, python3Packages.panel-material-ui: 0.16.7 -> 0.17.0
Date: Sat, 19 Dec 2026 03:13:24 +0000
Message-ID: <599003.rc4985891232@nixpkgs.nixlore.dev>
In-Reply-To: <599003.rc4845509440@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev> <599003.rc4845509440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003#discussion_r4985891232
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
> @@ -51,7 +50,6 @@ buildPythonPackage (finalAttrs: {
>      narwhals
>      nh3
>      packaging
> -    pandas

I added `optional-dependencies`, with `pandas` in recommended.

But we don’t need `nativeCheckInputs`, tests are not run.
