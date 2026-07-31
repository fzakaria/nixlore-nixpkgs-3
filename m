From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Fri, 31 Jul 2026 12:34:49 +0000
Message-ID: <41340.c5142910149@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-5142910149
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing! Linking merged patches from that issue:

* https://gcc.gnu.org/cgit/gcc/commit/?id=619a5e5586759a3ed16baf1333728664b06b0451 ([Github mirror](https://github.com/gcc-mirror/gcc/commit/619a5e5586759a3ed16baf1333728664b06b0451))
* https://gcc.gnu.org/cgit/gcc/commit/?id=f92e603f22924348b005d2acdebfda8a2c159773 ([Github mirror](https://github.com/gcc-mirror/gcc/commit/f92e603f22924348b005d2acdebfda8a2c159773))

As of now they don't seem to be in a GCC release yet.

Thanks @trofi for the upstream reporting and write-ups!
