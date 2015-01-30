From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Patch kbd to add the dvorak programmer (dvp) keymap
Date: Fri, 30 Jan 2015 13:30:20 +0000
Message-ID: <6068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6068
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #6060, `kbd` lack the dvorak programmer keymapping by default even when X as accept it by default.

This patch modify the `kbd` package to add this missing mapping.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6068
base-commit: 7ccd3630156652c322a54b507823d5034899a2e8
