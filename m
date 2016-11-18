From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake/bro: Unable to find python (FindPythonInterp)
Date: Fri, 18 Nov 2016 11:46:24 +0000
Message-ID: <20522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20522
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While trying out Bro 2.5:

```bash -- Found ZLIB: /nix/store/22jwswcrscg0h0fd8pij0l6sc83hkg2p-zlib-1.2.8/lib/libz.so (found version "1.2.8")
CMake Error at aux/binpac/CMakeLists.txt:17 (message):
   Could not find prerequisite package 'PythonInterp'
```

I'm not sure if this is a CMake problem or a faulty Bro build script.

This happened in between Bro releases: https://github.com/bro/cmake/commit/d58a72d1a1a81e83779f1e1d1e539c216e98135e



### Steps to reproduce



## Technical details

* System: master
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20522
