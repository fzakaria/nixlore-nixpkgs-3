From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] docs and glibc: explicit comments on glibc executables not being in the first output
Date: Mon, 06 Nov 2017 14:36:17 +0000
Message-ID: <31320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31320
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The chapter on multiple outputs mentions the commonly adopted convention to put the binaries in the package's first output. The `glibc` package contradticts this convention and I have spent quite some time figuring out why I cannot find `ldd` in `glibc` as prescribed. 

This commit adds the brief description of this deliberate exception in `glibc` package and why it exists (#30984) to the nixpkgs guide 

###### Things done
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31320
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
