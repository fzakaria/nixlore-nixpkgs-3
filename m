From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: logseq_og
Date: Sun, 27 Dec 2026 18:22:15 +0000
Message-ID: <607814.c8127296978@nixpkgs.nixlore.dev>
In-Reply-To: <607814@nixpkgs.nixlore.dev>
References: <607814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607814#issuecomment-8127296978
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227182215.MwgRmYb116V_aOR2j-Iq7ucZEKVaP0jKDJzrk33J5EY@z>

Same here:

```
error: Cannot build '/nix/store/q676g3fasm723bsql4wfbvzf9pcgl5s8-logseq-og-1.0.0-unstable-2026-11-18.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/swdrr9a6i8gya5g14r4hm71q5k5qrqlh-logseq-og-1.0.0-unstable-2026-11-18
       Last 25 log lines:
       > ❯ Checking your system
       > ❯ Checking package manager version
       > ✔ Found yarn@1.22.22
       > ✔ Checking your system
       > ❯ Preparing to package application
       > ✔ Preparing to package application
       > ❯ Running packaging hooks
       > ❯ Running generateAssets hook
       > ✔ Running generateAssets hook
       > ❯ Running prePackage hook
       > ✔ Running prePackage hook
       > ✔ Running packaging hooks
       > ❯ Packaging application
       > › Determining targets...
       > ❯ Packaging for x64 on linux
       > ❯ Copying files
       > ❯ Preparing native dependencies
       > ❯ Finalizing package
       > [18:18:11] Finished 'electronMaker' after 11 min
       > Done in 716.33s.
       > finished yarnBuildHook
       > buildPhase completed in 11 minutes 56 seconds
       > Running phase: installPhase
       > cp: missing destination file operand after '/nix/store/swdrr9a6i8gya5g14r4hm71q5k5qrqlh-logseq-og-1.0.0-unstable-2026-11-18/share/logseq-og'
       > Try 'cp --help' for more information.
       For full logs, run:
         nix log /nix/store/q676g3fasm723bsql4wfbvzf9pcgl5s8-logseq-og-1.0.0-unstable-2026-11-18.drv
```
