From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Sun, 11 Jun 2017 11:56:21 +0000
Message-ID: <26508.c307624553@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#issuecomment-307624553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

peercoind fails to build:

```
these derivations will be built:
  /nix/store/zslm1jfbnrii9yxnpvspjr5518pxdm36-peercoind-0.5.4ppc.drv
building path(s) ‘/nix/store/jwncf41m24nf57mmk1sxqlprvcjdavc0-peercoind-0.5.4ppc’
unpacking sources
unpacking source archive /nix/store/wr1rhy83h8lvv7l1p9jg0v973dfy989w-peercoin-v0.5.4ppc-src
source root is peercoin-v0.5.4ppc-src
patching sources
configuring
no configure script, doing nothing
building
/nix/store/jdpwa3nmjwbcw05hxm89rsgmd6n7bk2s-stdenv/setup: line 917: qmake: command not found
builder for ‘/nix/store/zslm1jfbnrii9yxnpvspjr5518pxdm36-peercoind-0.5.4ppc.drv’ failed with exit code 127
error: build of ‘/nix/store/zslm1jfbnrii9yxnpvspjr5518pxdm36-peercoind-0.5.4ppc.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
