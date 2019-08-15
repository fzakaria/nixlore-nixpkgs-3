From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mtr 0.92 -> 0.93 breaks darwin build
Date: Thu, 15 Aug 2019 18:22:32 +0000
Message-ID: <66688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66688
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit 32526e65bd94535194dd74a912dbdb71e3992712 by @peterhoeg introduces a dependency on a Linux-only library, `libcap`. The previous version was working fine on darwin, so at the very least should be offered if 0.93 no longer functions there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66688
