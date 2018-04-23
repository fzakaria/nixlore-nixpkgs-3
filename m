From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] cc-wrapper use xargs
Date: Mon, 23 Apr 2018 03:46:54 +0000
Message-ID: <39353.c383446392@nixpkgs.nixlore.dev>
In-Reply-To: <39353@nixpkgs.nixlore.dev>
References: <39353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39353#issuecomment-383446392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39353&attempt_id=692703b4-6441-4355-b718-cc13f50b58dc)

Attempted: arb, diskrsync, eclib, enhanced-ctorrent, zfs

The following builds were skipped because they don't evaluate on aarch64-linux: mono

Partial log (click to expand)
```
cannot build derivation '/nix/store/5ya35x1y4w0gf42gjjmkp5bvm4n7b3g7-python2.7-hg-git-0.8.11.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/1i9z72qqdi8nb9l73iqd0y55slcxhwn0-mercurial-4.5.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/kpbk8xn1jn65dg3kdlfsxb2m09sd7mqz-texlive-core-big.bin-2017.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/q1zpa37fyjbcgvbd70cabcy3z2m12xpv-go-1.10.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/gnjjz08m8vq79vvb2r3d2iq6a3yirb95-texlive-combined-basic-2017.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/nw4xpmjzgng8am9hvi9yrg6rhbx9zmmb-govers-20150109-3b5f175.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zlx6k9j1m80vxjpki0d9rp6mmm0fcwdy-pari-2.9.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/fc7gvhcs4j5dbgvwyz63l33a3ns3acia-diskrsync-unstable-2018-02-03.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/66n90x7qgaklz0fjh0nvxvmqsi8asmi7-eclib-20171002.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/66n90x7qgaklz0fjh0nvxvmqsi8asmi7-eclib-20171002.drv', '/nix/store/c1qldgjbc24jyxlzi827xfm4iy9qk5g0-arb-2.13.0.drv', '/nix/store/fc7gvhcs4j5dbgvwyz63l33a3ns3acia-diskrsync-unstable-2018-02-03.drv', '/nix/store/krrx3n84axxjyyym9fz16ynpfkwrmc00-enhanced-ctorrent.drv', '/nix/store/n2wd73qcc4is7gxfk2082y1p0fc2q0k6-zfs-user-0.7.8.drv' failed
```
