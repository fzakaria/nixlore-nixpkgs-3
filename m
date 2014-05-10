From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvm+clang: 3.4.1 update
Date: Sat, 10 May 2014 15:39:48 +0000
Message-ID: <2601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2601
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bundled with mesa update to save rebuilding time.
- The clang part is slightly hacky, but I saw no easy better solution.
- The rest of the llvm suite haven't changed upstream.
- I tested building all three on x86_64-linux.

Any comments, e.g. from llvm/clang users/maintainers?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2601
base-commit: 8f5fea5ab01106f4043b0e2dbac07d10017c1c22
