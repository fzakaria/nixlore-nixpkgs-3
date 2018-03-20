From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Tue, 20 Mar 2018 23:58:01 +0000
Message-ID: <37316.c374797307@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-374797307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=24af8fdc-1b48-48b0-b41d-ed5427e9b805)

Attempted: qutebrowser

Partial log (click to expand)
```
[4396/17378] CXX obj/third_party/icu/bundled_icui18n/collationsettings.o
[4397/17378] CXX obj/third_party/icu/bundled_icui18n/coptccal.o
[4398/17378] CXX obj/third_party/hunspell/hunspell/affentry.o
[4399/17378] CXX obj/third_party/WebKit/Source/platform/wtf/wtf/strtod.o
[4400/17378] CXX obj/third_party/icu/bundled_icui18n/collationsets.o
[4401/17378] CXX obj/third_party/hunspell/hunspell/phonet.o
building of '/nix/store/irmwj8p8xq4j11jwqjw0xvsdgv6hxhwp-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/zj2h89iwzl5ic1jzwy2qpgflz6902q7b-python3.6-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d9l18rb9jvfskxb7s44pnml5cbgng069-qutebrowser-1.2.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/d9l18rb9jvfskxb7s44pnml5cbgng069-qutebrowser-1.2.0.drv' failed
```
