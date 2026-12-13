From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Sun, 13 Dec 2026 16:21:07 +0000
Message-ID: <601889.c7675835946@nixpkgs.nixlore.dev>
In-Reply-To: <601889@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889#issuecomment-7675835946
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213162107.lSRWefmr49w6bpmy-5xqHNeTOeGu7xpv2vWxH8rnQq8@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601889`
Commit: `7d7c9cb742462060baaddfb42029941078b6e043`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- syncthingtray
- tageditor

  ✅ 5 packages built:

- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- kdePackages.qtutilities (qt6Packages.qtutilities)
- libsForQt5.qtutilities
- libsForQt5.qtforkawesome
- syncthingtray-minimal

---
### `aarch64-linux`

  ✅ 7 packages built:

- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- libsForQt5.qtforkawesome
- libsForQt5.qtutilities
- qt6Packages.qtutilities (kdePackages.qtutilities)
- syncthingtray-minimal
- syncthingtray
- tageditor

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- syncthingtray
- syncthingtray-minimal

  ✅ 5 packages built:

- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- libsForQt5.qtforkawesome
- libsForQt5.qtutilities
- qt6Packages.qtutilities (kdePackages.qtutilities)
- tageditor

---

syncthingtray
<pre>warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org; retrying in 321 ms (attempt 1/5)
warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org; retrying in 574 ms (attempt 2/5)
warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org; retrying in 1209 ms (attempt 3/5)
warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org; retrying in 2313 ms (attempt 4/5)
warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org
Using versionCheckHook</pre>

tageditor
<pre>warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org; retrying in 321 ms (attempt 1/5)
warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org; retrying in 604 ms (attempt 2/5)
warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org; retrying in 1311 ms (attempt 3/5)
warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org; retrying in 2458 ms (attempt 4/5)
warning: unable to download &#x27;https://nixpkgs-update-cache.nix-community.org/nix-cache-info&#x27;: Could not resolve hostname (6) Could not resolve host: nixpkgs-update-cache.nix-community.org
copying path &#x27;/nix/store/sj9lyw482y90l78i5gzfayi121c85mal-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/rlycigjd385bf9qs0kiiga5xcm1fgfim-tagparser-12.5.4&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4pzmr0q0xdqlffamdxi5314r5c4syn6x-libid3tag-0.16.4&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/b6bpapry5gv18lmw36x1w9cbb78cdr07-mp4v2-2.1.3-lib&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/33inmzawfv49j753r7m46jhwkcjbhy3a-libid3tag-0.16.4-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/a0fbl2cr1d03qyxgciavzb0xv49y1chl-mp4v2-2.1.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/v2pjyn5n9jliwjncqbcmb6jr72ppmmh3-mp4v2-2.1.3-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>

---

syncthingtray
<pre>
-- Using Qt WebEngine as web view provider.
-- Using template for webviewdefs.h.in from QT_UTILITIES installation.
-- Using template for webviewincludes.h.in from QT_UTILITIES installation.
-- Linking syncthingwidgets against Qt module Qt6::Network.
-- Linking syncthingwidgets against Qt module Qt6::Concurrent.
-- Linking syncthingwidgets against Qt module Qt6::Gui.
-- Linking syncthingwidgets against Qt module Qt6::Widgets.
-- Linking syncthingwidgets against Qt module Qt6::Qml.
-- Linking syncthingwidgets against Qt module Qt6::Quick.
-- Linking syncthingwidgets against Qt module Qt6::Svg.
CMake Error at /nix/store/p36r10rqn4y608qksd0029nhk6hl0xf5-qtutilities-6.24.0/share/qtutilities/cmake/modules/QtLinkage.cmake:86 (message):
  The CMake module Qt6QuickControls2macOS does not provide the target
  Qt6::QuickControls2macOS.
Call Stack (most recent call first):
  /nix/store/p36r10rqn4y608qksd0029nhk6hl0xf5-qtutilities-6.24.0/share/qtutilities/cmake/modules/QtConfig.cmake:78 (use_qt_module)
  syncthingwidgets/CMakeLists.txt:434 (include)

-- Configuring incomplete, errors occurred!</pre>

syncthingtray-minimal
<pre>  syncthingwidgets/CMakeLists.txt:377 (qt_add_qml_module)

-- Built-in web view has been disabled.
-- Linking syncthingwidgets against Qt module Qt6::Network.
-- Linking syncthingwidgets against Qt module Qt6::Concurrent.
-- Linking syncthingwidgets against Qt module Qt6::Gui.
-- Linking syncthingwidgets against Qt module Qt6::Widgets.
-- Linking syncthingwidgets against Qt module Qt6::Qml.
-- Linking syncthingwidgets against Qt module Qt6::Quick.
-- Linking syncthingwidgets against Qt module Qt6::Svg.
CMake Error at /nix/store/p36r10rqn4y608qksd0029nhk6hl0xf5-qtutilities-6.24.0/share/qtutilities/cmake/modules/QtLinkage.cmake:86 (message):
  The CMake module Qt6QuickControls2macOS does not provide the target
  Qt6::QuickControls2macOS.
Call Stack (most recent call first):
  /nix/store/p36r10rqn4y608qksd0029nhk6hl0xf5-qtutilities-6.24.0/share/qtutilities/cmake/modules/QtConfig.cmake:78 (use_qt_module)
  syncthingwidgets/CMakeLists.txt:434 (include)

-- Configuring incomplete, errors occurred!</pre>
