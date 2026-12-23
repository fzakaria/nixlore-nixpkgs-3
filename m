From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc1001: init at 10.0.1-rc1
Date: Wed, 23 Dec 2026 19:25:26 +0000
Message-ID: <589534.c8005829349@nixpkgs.nixlore.dev>
In-Reply-To: <589534@nixpkgs.nixlore.dev>
References: <589534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589534#issuecomment-8005829349
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs to adjust `patches/Cabal-3.16-paths-fix-cycle-aarch64-darwin.patch` to fix the aarch64-darwin build.
