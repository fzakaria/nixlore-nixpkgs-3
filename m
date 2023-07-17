From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 17 Jul 2023 16:37:01 +0000
Message-ID: <43795.c1638491055@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1638491055
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an established interface for mixing `pkgsStatic` with [`pkgsCross`](https://nix.dev/tutorials/cross-compilation)? This would be helpful in cross-compiling production Linux AMD64 binaries on ARM Macs without having to fall back to Docker ecosystem.

You can get any combination you want by using crossSystem
