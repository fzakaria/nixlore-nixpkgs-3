From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greenclip: 2.0.1 -> 3.0.2
Date: Sat, 21 Jul 2018 22:24:22 +0000
Message-ID: <43891.c406827262@nixpkgs.nixlore.dev>
In-Reply-To: <43891@nixpkgs.nixlore.dev>
References: <43891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43891#issuecomment-406827262
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greenclip got updated on master, but it's still failing for me
```
Preprocessing library for wordexp-0.2.0.0..
Building library for wordexp-0.2.0.0..
[1 of 2] Compiling System.Wordexp   ( dist/build/System/Wordexp.hs, dist/build/System/Wordexp.o )

src/System/Wordexp.chs:26:39: error:
    Module ‘Data.Semigroup’ does not export ‘Monoid(..)’
   |
26 | #include <wordexp.h>
   |                                       ^^^^^^^^^^
builder for '/nix/store/hnrazwnxmawfzmqj7wjaka0jg4wr890n-wordexp-0.2.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/m4zdmqbcy9llrcdipm68j8mrkys1wl2z-greenclip-3.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ch9lsibwbdlm4azyfb09l2adjd9x6x63-i3-config.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6m1yychpv1hznv6qrbwcbfyc6m9dq3ck-all.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6m1yychpv1hznv6qrbwcbfyc6m9dq3ck-all.drv' failed
```
