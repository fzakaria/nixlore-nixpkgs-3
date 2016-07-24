From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZSWAP is not available in the nix kernels
Date: Sun, 24 Jul 2016 19:03:27 +0000
Message-ID: <11596.c234795463@nixpkgs.nixlore.dev>
In-Reply-To: <11596@nixpkgs.nixlore.dev>
References: <11596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11596#issuecomment-234795463
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just merged in `nixos-unstable` containing 7b9c493, and now I have:

```
$ journalctl -b | grep zswap
Jul 24 14:36:46 alpha kernel: zswap: default zpool zbud not available
Jul 24 14:36:46 alpha kernel: zswap: pool creation failed
```
