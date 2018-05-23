From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 10:31:38 +0000
Message-ID: <40967.c391300263@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391300263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=0d1ea583-de7a-4b1d-88c8-50a97be67a43)

Attempted: openssh

Partial log (click to expand)
```
cannot build derivation '/nix/store/yyak2dwnflprwijrnjj46h1yh444fgwh-automake-1.16.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/g745bwv3jw4l6ksxl5sy4m3d59vl89jx-perl-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/2g32qdyrwng2yf35hxbvg5yqz08zgsm9-help2man-1.47.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ca0r7pfydgxllqmi2b1k85k2r029mlv6-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1fziasrx4y2byl86ps8ypihjv1gas85w-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3z6gdj551gw4mh8mzr14zljs391lxyc0-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ahp6s5rdq1plz51fmlhs9dzpnscpjzsd-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/m76pnfp4khy4gbj23c84wxrashxz8ans-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/k2i8sspr7c6bpa60969qmas9qn5rj71v-openssh-7.7p1.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/k2i8sspr7c6bpa60969qmas9qn5rj71v-openssh-7.7p1.drv' failed
```
