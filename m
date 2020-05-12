From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] arrow-cpp: 0.16.0 -> 0.17.1
Date: Tue, 12 May 2020 00:37:49 +0000
Message-ID: <87638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87638
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Linux
  - [x] `arrow-cpp` builds
  - [x] `python3Packages.pyarrow` builds
  - [x] `python38Packages.pyarrow` builds
  - [ ] `pkgsi686Linux.arrow-cpp` builds
  - [x] `pkgsStatic.arrow-cpp` builds
- Darwin
  - [x] `arrow-cpp` builds
  - [x] `python3Packages.pyarrow` builds
  - [ ] ~~`python38Packages.pyarrow` builds~~ (`python38Packages.numexpr` broken)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87638
base-commit: f59b843a3b23121d2a74f76783220fce2bf2c346
