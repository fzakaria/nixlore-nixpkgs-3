From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openobex error on nixos-rebuild
Date: Sat, 15 Nov 2014 01:05:44 +0000
Message-ID: <4987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4987
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
CMake Error at udev/cmake_install.cmake:60 (FILE):
  file INSTALL cannot copy file
  "/tmp/nix-build-openobex-1.7.1.drv-0/openobex-1.7.1-Source/build/udev/openobex.rules"
  to
  "/nix/store/mp71p0bdm6awpwybz3v03cjh22wvr4i5-systemd-217/lib/udev/rules.d/60-openobex.rules".
Call Stack (most recent call first):
  cmake_install.cmake:39 (INCLUDE)


make: *** [install] Error 1
builder for `/nix/store/ph6hmhr376jh6j0g475hv8sylj6i7glq-openobex-1.7.1.drv' failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4987
