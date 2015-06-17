From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Erlang with wxSupport using wxmac on darwin
Date: Wed, 17 Jun 2015 13:55:56 +0000
Message-ID: <8367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8367
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add rez and derez tools (based on setfile)
- add wxmac (based on the formula in homebrew)
- erlang uses wxmac instead of wxGTK when running darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8367
base-commit: 3d2a2fdd6ff836219c0003e9a105e5c8258bde3e
