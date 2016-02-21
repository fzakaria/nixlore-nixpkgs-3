From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: numpy fails to build on newer CPUs (due to current openblas 0.2.14 dependency)
Date: Sun, 21 Feb 2016 13:58:21 +0000
Message-ID: <13163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13163
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But we cannot upgrade to openblas 0.2.15 either, due to runtime issues (segfault?). Possible fix is to package the openblas 'develop' branch.

See discussions:

https://github.com/NixOS/nixpkgs/commit/73e9cb9748bdd5e3343972aafd094669d629ff3a#commitcomment-16220474

https://github.com/xianyi/OpenBLAS/issues/583#issuecomment-186578789

CC @FRidh.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13163
