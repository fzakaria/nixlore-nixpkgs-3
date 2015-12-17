From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZSWAP is not available in the nix kernels
Date: Thu, 17 Dec 2015 19:45:02 +0000
Message-ID: <11596.c165561555@nixpkgs.nixlore.dev>
In-Reply-To: <11596@nixpkgs.nixlore.dev>
References: <11596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11596#issuecomment-165561555
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is simply compiling a custom kernel with `ZSWAP_... y` in `kernelExtraConfig` not an option?

Anecdotal experience: zswap can be quite unstable even on release kernels (4.3, here). I'd be weary of building it in by default.
