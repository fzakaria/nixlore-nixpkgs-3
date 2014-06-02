From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Vim huge nogui
Date: Mon, 02 Jun 2014 01:07:51 +0000
Message-ID: <2808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2808
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds on my other PR #2807.

This adds `vimHuge` and `vimHugeWrapper` packages by extending `vim_configurable`.

`vim_configurable` now accepts a `withGui` argument; when `false`, `--enable-gui` is elided along with the otherwise requisite nativeBuildInputs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2808
base-commit: 2f43cd3793fff581f7931e8b85bf3c92887f3761
