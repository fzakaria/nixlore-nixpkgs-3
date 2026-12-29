From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torch-mlir: init at 0-unstable-2026-12-28
Date: Tue, 29 Dec 2026 16:57:57 +0000
Message-ID: <608658.c8193089999@nixpkgs.nixlore.dev>
In-Reply-To: <608658@nixpkgs.nixlore.dev>
References: <608658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608658#issuecomment-8193089999
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229165757.Lhjam40CUePdqyR1UzGY6WNhH7BYMpQXAOkjOaGKn4g@z>

> You'll find many instances of `toPythonApplication` in `pkgs/by-name/` and use of `buildPythonPackage` in `pkgs/development/python-modules/`.
> 
> Regarding the clang stdenv: Try using the pattern `buildPythonPackage.override { stdenv = clangStdenv; } (finalAttrs: {`

Thanks for the suggestion. Applied in last commit. Built locally and it works. Will squash if/when approved.
