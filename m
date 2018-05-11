From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Fri, 11 May 2018 10:41:47 +0000
Message-ID: <40149.c388328636@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#issuecomment-388328636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40149&attempt_id=0e1b769d-e8ed-4466-b6c2-e403b14b0642)

Attempted: qt5.qtwebengine

Partial log (click to expand)
```
[4741/17529] CXX obj/third_party/icu/bundled_icuuc/ushape.o
[4742/17529] CXX obj/third_party/icu/bundled_icuuc/ucnvdisp.o
[4743/17529] CXX obj/third_party/icu/bundled_icui18n/csrmbcs.o
[4744/17529] CXX obj/third_party/icu/bundled_icui18n/inputext.o
[4745/17529] CXX obj/third_party/icu/bundled_icuuc/utf_impl.o
[4746/17529] CXX obj/third_party/icu/bundled_icui18n/utf8collationiterator.o
[4747/17529] CXX obj/third_party/icu/bundled_icui18n/udatpg.o
[4748/17529] CXX obj/third_party/icu/bundled_icuuc/ubiditransform.o
building of '/nix/store/spbf5p9f8kg05rkdihn97qypx6pz4mr1-qtwebengine-5.10.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/spbf5p9f8kg05rkdihn97qypx6pz4mr1-qtwebengine-5.10.1.drv' failed
```
