From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: 12.0.1 -> 13.0.0
Date: Thu, 03 Nov 2016 23:29:31 +0000
Message-ID: <20139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20139
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] OS X
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using (mass rebuild)
- [x] Tested execution of all binary files (none)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

`dlopen-absolute-paths.diff ` is no longer necessary as mesa does not depend on libudev anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20139
base-commit: d0ae7b973d8a4f064324a058a83385a68b177e72
