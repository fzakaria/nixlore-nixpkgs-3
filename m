From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support building outside of the store
Date: Thu, 18 Dec 2014 05:06:56 +0000
Message-ID: <5379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5379
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I'm testing packages I'd like to build them without writing the result to the store. By default `nix-build` creates a root, so it's important to remember to delete the root or the result will stay in the store forever. I still want the resulting binaries so `--readonly-mode` is not an option.

Maybe adding an `output-root-dir` option to `nix-build` with a default that write to the store

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5379
