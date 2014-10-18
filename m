From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix MacVim by using clang.
Date: Sat, 18 Oct 2014 05:19:37 +0000
Message-ID: <4576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4576
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `clangStdenv`
- Remove platform specific Python `#include`
- Fix missing `MACOS_X_UNIX` define
- Bump version up
- Ignore warnings
- Don't attempt to find libs in `/usr/local`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4576
base-commit: 3d24675345b3b34ee95edaf83fbcfb2cfbc0d717
