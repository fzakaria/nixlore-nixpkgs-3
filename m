From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Fri, 11 May 2018 07:00:35 +0000
Message-ID: <40149.c388278854@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#issuecomment-388278854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40149&attempt_id=a424141e-0252-44ba-bbab-82aef13d1cbb)

Attempted: qt5.qtwebengine

Partial log (click to expand)
```
[4846/17529] CXX obj/third_party/icu/bundled_icuuc/sharedobject.o
[4847/17529] CXX obj/third_party/icu/bundled_icui18n/ucol.o
[4848/17529] CXX obj/third_party/icu/bundled_icui18n/tmutamt.o
[4849/17529] CXX obj/third_party/icu/bundled_icuuc/stringtriebuilder.o
[4850/17529] CXX obj/third_party/icu/bundled_icuuc/cstr.o
[4851/17529] CXX obj/third_party/icu/bundled_icuuc/dictionarydata.o
[4852/17529] CXX obj/third_party/icu/bundled_icuuc/ucol_swp.o
[4853/17529] CXX obj/third_party/icu/bundled_icuuc/ubidiln.o
building of '/nix/store/spbf5p9f8kg05rkdihn97qypx6pz4mr1-qtwebengine-5.10.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/spbf5p9f8kg05rkdihn97qypx6pz4mr1-qtwebengine-5.10.1.drv' failed
```
