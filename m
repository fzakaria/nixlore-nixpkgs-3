From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sun, 31 May 2020 18:22:08 +0000
Message-ID: <82342.rc432971399@nixpkgs.nixlore.dev>
In-Reply-To: <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r432971399
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -75,6 +75,69 @@ pkgs.rustPlatform.buildRustPackage {
> [...]
> +
> +There will obviously be some corner-cases not listed above where it's sensible to disable tests.
> +The above are just guidelines, and exceptions may be granted on a case-by-case basis.
> +
> +However, please check if it's possible to disable a problematic subset of the
> +test suite and leave a comment explaining your reasoning.
> +
> +### Building a package in the `debug` mode

```suggestion
### Building a package in `debug` mode
```
