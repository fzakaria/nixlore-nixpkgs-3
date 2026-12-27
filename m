From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc912: fix cross build picking up target libffi
Date: Sun, 27 Dec 2026 08:18:30 +0000
Message-ID: <607766.c8115709222@nixpkgs.nixlore.dev>
In-Reply-To: <607766@nixpkgs.nixlore.dev>
References: <607766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607766#issuecomment-8115709222
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested cross to both riscv64 and x86_64-netbsd. Both failed with different errors about libffi before, both succeed now.
