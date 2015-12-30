From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZSWAP is not available in the nix kernels
Date: Wed, 30 Dec 2015 05:15:58 +0000
Message-ID: <11596.c167938289@nixpkgs.nixlore.dev>
In-Reply-To: <11596@nixpkgs.nixlore.dev>
References: <11596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11596#issuecomment-167938289
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must have been thinking of zsomethingelse, as was all the rage around 3.0 (frontswap? cleancache? I really can't remember). `CONFIG_ZSWAP` would be boolean.

And `kernelExtraConfig` the way to go.
