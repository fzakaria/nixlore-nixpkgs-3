From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 01:26:17 +0000
Message-ID: <50293.c438502848@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438502848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=269e47ac-14d0-4c4e-943d-0264ba76e371)

Attempted: rhvoice, mapnik, serf, pythonPackages.Nuitka, toluapp, btanks, the-powder-toy, mongodb, mariadb, clasp, ndn-cxx, ns-3, termbox, blockhash, weighttp

The following builds were skipped because they don't evaluate on x86_64-darwin: jackmix, klick, mixxx, nova-filters, giv, mypaint, swift-im, bombono, pythonPackages.pyexiv2, godot, hammer, dxx-rebirth, endless-sky, globulation2, fceux, gpsd, lprof, a2jmidid, ams-lv2, ardour, fomp, guitarix, ingen, jalv, mda_lv2, non, patchage, hamster-time-tracker, kupfer, xiphos, xfce.xfce4-dockbarx-plugin, xfce.xfce4-namebar-plugin, dropbox, aubio, lilv, lv2, lvtk, ntk, raul, sratom, suil, ganv, serd, sord, wxmupen64plus, jackaudio, pflask, glmark2, stp, ingen

Partial log (click to expand)
```
clang++ -o build/nixos/third_party/s2/strings/split.o -c -Woverloaded-virtual -Wpessimizing-move -Wredundant-move -Wno-undefined-var-template -std=c++11 -fno-omit-frame-pointer -fno-strict-aliasing -ggdb -pthread -Wall -Wsign-compare -Wno-unknown-pragmas -Winvalid-pch -O2 -Wno-unused-local-typedefs -Wno-unused-function -Wno-unused-private-field -Wno-deprecated-declarations -Wno-tautological-constant-out-of-range-compare -Wno-unused-const-variable -Wno-missing-braces -Wno-inconsistent-missing-override -Wno-potentially-evaluated-expression -fstack-protector-strong -fno-builtin-memcmp -Isrc/third_party/s2 -DNDEBUG -DBOOST_THREAD_VERSION=4 -DBOOST_THREAD_DONT_PROVIDE_VARIADIC_THREAD -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_OPTIONAL_USE_SINGLETON_DEFINITION_OF_NONE -Isrc/third_party/s2 -Ibuild/nixos -Isrc src/third_party/s2/strings/split.cc
clang++ -o build/nixos/third_party/s2/strings/stringprintf.o -c -Woverloaded-virtual -Wpessimizing-move -Wredundant-move -Wno-undefined-var-template -std=c++11 -fno-omit-frame-pointer -fno-strict-aliasing -ggdb -pthread -Wall -Wsign-compare -Wno-unknown-pragmas -Winvalid-pch -O2 -Wno-unused-local-typedefs -Wno-unused-function -Wno-unused-private-field -Wno-deprecated-declarations -Wno-tautological-constant-out-of-range-compare -Wno-unused-const-variable -Wno-missing-braces -Wno-inconsistent-missing-override -Wno-potentially-evaluated-expression -fstack-protector-strong -fno-builtin-memcmp -Isrc/third_party/s2 -DNDEBUG -DBOOST_THREAD_VERSION=4 -DBOOST_THREAD_DONT_PROVIDE_VARIADIC_THREAD -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_OPTIONAL_USE_SINGLETON_DEFINITION_OF_NONE -Isrc/third_party/s2 -Ibuild/nixos -Isrc src/third_party/s2/strings/stringprintf.cc
clang++ -o build/nixos/third_party/s2/strings/strutil.o -c -Woverloaded-virtual -Wpessimizing-move -Wredundant-move -Wno-undefined-var-template -std=c++11 -fno-omit-frame-pointer -fno-strict-aliasing -ggdb -pthread -Wall -Wsign-compare -Wno-unknown-pragmas -Winvalid-pch -O2 -Wno-unused-local-typedefs -Wno-unused-function -Wno-unused-private-field -Wno-deprecated-declarations -Wno-tautological-constant-out-of-range-compare -Wno-unused-const-variable -Wno-missing-braces -Wno-inconsistent-missing-override -Wno-potentially-evaluated-expression -fstack-protector-strong -fno-builtin-memcmp -Isrc/third_party/s2 -DNDEBUG -DBOOST_THREAD_VERSION=4 -DBOOST_THREAD_DONT_PROVIDE_VARIADIC_THREAD -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_OPTIONAL_USE_SINGLETON_DEFINITION_OF_NONE -Isrc/third_party/s2 -Ibuild/nixos -Isrc src/third_party/s2/strings/strutil.cc
Generating placeholder library build/nixos/third_party/s2/strings/libstrings.a
Skipping ranlib for build/nixos/third_party/s2/strings/libstrings.a
clang++ -o build/nixos/third_party/s2/util/coding/coder.o -c -Woverloaded-virtual -Wpessimizing-move -Wredundant-move -Wno-undefined-var-template -std=c++11 -fno-omit-frame-pointer -fno-strict-aliasing -ggdb -pthread -Wall -Wsign-compare -Wno-unknown-pragmas -Winvalid-pch -O2 -Wno-unused-local-typedefs -Wno-unused-function -Wno-unused-private-field -Wno-deprecated-declarations -Wno-tautological-constant-out-of-range-compare -Wno-unused-const-variable -Wno-missing-braces -Wno-inconsistent-missing-override -Wno-potentially-evaluated-expression -fstack-protector-strong -fno-builtin-memcmp -Isrc/third_party/s2 -Isrc/third_party/gflags-2.0/src -DNDEBUG -DBOOST_THREAD_VERSION=4 -DBOOST_THREAD_DONT_PROVIDE_VARIADIC_THREAD -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_OPTIONAL_USE_SINGLETON_DEFINITION_OF_NONE -Isrc/third_party/s2 -Ibuild/nixos -Isrc src/third_party/s2/util/coding/coder.cc
clang++ -o build/nixos/third_party/s2/util/coding/varint.o -c -Woverloaded-virtual -Wpessimizing-move -Wredundant-move -Wno-undefined-var-template -std=c++11 -fno-omit-frame-pointer -fno-strict-aliasing -ggdb -pthread -Wall -Wsign-compare -Wno-unknown-pragmas -Winvalid-pch -O2 -Wno-unused-local-typedefs -Wno-unused-function -Wno-unused-private-field -Wno-deprecated-declarations -Wno-tautological-constant-out-of-range-compare -Wno-unused-const-variable -Wno-missing-braces -Wno-inconsistent-missing-override -Wno-potentially-evaluated-expression -fstack-protector-strong -fno-builtin-memcmp -Isrc/third_party/s2 -Isrc/third_party/gflags-2.0/src -DNDEBUG -DBOOST_THREAD_VERSION=4 -DBOOST_THREAD_DONT_PROVIDE_VARIADIC_THREAD -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_OPTIONAL_USE_SINGLETON_DEFINITION_OF_NONE -Isrc/third_party/s2 -Ibuild/nixos -Isrc src/third_party/s2/util/coding/varint.cc
Generating placeholder library build/nixos/third_party/s2/util/coding/libcoding.a
building of '/nix/store/kn3fpd1nbs6f39qmqdrw1yy15j2nhf46-mongodb-3.4.10.drv' timed out after 3600 seconds
error: build of '/nix/store/1d1gia9vhhqwjdyj1f3llyd13ifzvkqd-the-powder-toy-92.5.drv', '/nix/store/6lb6xf5phbqj5n2zi76il0wg47nr0lng-battle-tanks-0.9.8083.drv', '/nix/store/81625n8csm13bzaxv50x7h9fpqxyhh45-rhvoice-unstable-2018-02-10.drv', '/nix/store/kn3fpd1nbs6f39qmqdrw1yy15j2nhf46-mongodb-3.4.10.drv', '/nix/store/xd8pn1fngy07dwn4c334j9zqf5s213yd-ns-3.28.drv' failed
```
