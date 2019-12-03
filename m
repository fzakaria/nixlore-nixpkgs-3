From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] itstool: fix double-shebang issue on macOS
Date: Tue, 03 Dec 2019 21:53:23 +0000
Message-ID: <74942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74942
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried this on Linux, where it should have no effect, but it does make make libgda (which is [failing on darwin](https://hydra.nixos.org/build/107729826)) work correctly on my machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74942
base-commit: edaa972160d05379075ac29db67c879aebc4cb46
