From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libunwind: add a patch to address a problem with Julia
Date: Thu, 03 Sep 2015 11:32:49 +0000
Message-ID: <9634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9634
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/JuliaLang/julia/issues/3469. Should be beneficial to other LLVM-JIT+libunwind projects as well (e.g. Pyston). I suppose we want this in `staging` first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9634
base-commit: 4028f8878683ed9fc281f376a05d2b5bbe8d1ace
