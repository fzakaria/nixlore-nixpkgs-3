From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get ghcjs-ng building on macos
Date: Sat, 19 May 2018 20:14:17 +0000
Message-ID: <40788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40788
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghcjs build process can't find `gcc` and it doesn't fallback to `clang` like other build systems do. I don't remember how the old ghcjs builder fixed this.

Build output: https://gist.github.com/pikajude/4fb07b316fa6924b086f62b2b7173eba

cc @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40788
