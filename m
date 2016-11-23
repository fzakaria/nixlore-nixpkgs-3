From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: 7.1.0 -> 7.2.0
Date: Wed, 23 Nov 2016 14:14:49 +0000
Message-ID: <20650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20650
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

nodejs 7.2.0 depends on libuv 1.10.1

[nodejs release notes](https://nodejs.org/en/blog/release/v7.2.0/)
[libuv changelog](https://github.com/libuv/libuv/blob/c1c55ee1aa071ff566dc486ba274969ada2c7e18/ChangeLog#L1)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20650
base-commit: 56366b5e668d4d5086cbadbb04c5dbc01a798581
