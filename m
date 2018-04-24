From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 3.1.2.1 -> 3.1.3.1
Date: Tue, 24 Apr 2018 21:54:53 +0000
Message-ID: <39440.c384092563@nixpkgs.nixlore.dev>
In-Reply-To: <39440@nixpkgs.nixlore.dev>
References: <39440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39440#issuecomment-384092563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39440&attempt_id=e2d3dbfa-b5f6-4f4f-88f2-a6f487f26de8)

Attempted: electrum-ltc

Partial log (click to expand)
```
make[1]: Entering directory '/build/git-2.16.3'
make[1]: 'GIT-VERSION-FILE' is up to date.
make[1]: Leaving directory '/build/git-2.16.3'
make: *** No rule to make target 'cmd-list.made', needed by 'doc.dep'.  Stop.
make: Leaving directory '/build/git-2.16.3/Documentation'
builder for '/nix/store/16cnpcnvfb52q74da98hd0fmq508nkgn-git-2.16.3.drv' failed with exit code 2
cannot build derivation '/nix/store/1dndyhqrqfdnhlkrir29n0k6lv9pj980-qtwebengine-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jchr4akg9f6yfrjm8xppzy97v0gbk063-python3.6-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dhwb1w1qpbaazkdrk834rfvpsyy8gclh-electrum-ltc-3.1.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dhwb1w1qpbaazkdrk834rfvpsyy8gclh-electrum-ltc-3.1.3.1.drv' failed
```
