From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Update ocaml to 4.02.1
Date: Tue, 21 Jul 2015 20:46:49 +0000
Message-ID: <8931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8931
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving to ocaml 4.02, but some packages won't compile easily. I plan to fix those things that are failing, but first I wanted to have an idea of the scope of fixing that, so this PR just makes them compile with the previous version.

I am not sure this is the best way to proceed, maybe is better to remove the failing packages from ocamlPackages_4_02_1 (they are broken anyway)?

Also, this contains some slightly unrelated bugs that were pointed out by nox. I am not sure why emacsmode and mysql are passing in hydra...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8931
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
