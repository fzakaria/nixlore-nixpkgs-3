From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bzip2: avoid https url in native build
Date: Mon, 23 Nov 2015 11:29:31 +0000
Message-ID: <11221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11221
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts https://github.com/NixOS/nixpkgs/pull/11127 and instead merges https://github.com/NixOS/nixpkgs/pull/11126 as we cannot have https urls in staging-small (for bootstrapping). See discussion at https://github.com/NixOS/hydra/issues/257 for more details.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11221
base-commit: db995a95ee5f9861cac3bd6bdc510810de68da62
