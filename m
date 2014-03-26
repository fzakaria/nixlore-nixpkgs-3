From: "redbaron" <redbaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix -fsanitize=... options for clang
Date: Wed, 26 Mar 2014 13:09:26 +0000
Message-ID: <2040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2040
X-GitHub-Login: redbaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using -fsanitize=... options clang implicitly
links binary to static libraries which are part of
llvm, but expects them to be found under clang prefix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2040
base-commit: fa49cba2373ee360e8b7cde24dc04dd000c19af4
