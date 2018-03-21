From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xinit: 1.3.4 -> 1.4.0
Date: Wed, 21 Mar 2018 15:35:50 +0000
Message-ID: <37575.c374981990@nixpkgs.nixlore.dev>
In-Reply-To: <37575@nixpkgs.nixlore.dev>
References: <37575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37575#issuecomment-374981990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37575&attempt_id=14822194-79d1-4841-936c-e9e7ca0a6722)

Attempted: xorg.xinit

Partial log (click to expand)
```
patching sources
applying patch /nix/store/k11g8drjmwkaax67pv6zbgxgw0jg941d-0002-sdksyms.sh-Use-CPPFLAGS-not-CFLAGS.patch
patching file hw/xfree86/Makefile.am
Hunk #1 FAILED at 48.
Hunk #2 succeeded at 137 (offset 2 lines).
1 out of 2 hunks FAILED -- saving rejects to file hw/xfree86/Makefile.am.rej
builder for '/nix/store/rgm93vx55ahww5ks7xs63vyzcvhvcn7n-xorg-server-1.18.4.drv' failed with exit code 1
cannot build derivation '/nix/store/4sycngpfh4p75zhjsja8x9snlcndjdmw-xorg-server-1.18.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g5s74rbzs3c53vh1id19qg4a1i4vg03s-xinit-1.4.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g5s74rbzs3c53vh1id19qg4a1i4vg03s-xinit-1.4.0.drv' failed
```
