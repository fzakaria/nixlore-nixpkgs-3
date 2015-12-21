From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gradle: 2.8 -> 2.9
Date: Mon, 21 Dec 2015 03:25:47 +0000
Message-ID: <11853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11853
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Built with `nix-build -A gradle`
- Installed with `nix-env -f . -i gradle`
- `gradle --version` outputs version 2.9 (confirming the installation works)

I kept 2.8 around because there are breaking changes between 2.8 and 2.9.

Pinging @jagajaga @bendlas @volhovM since you guys were just working on Gradle a few days ago.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11853
base-commit: a326ab17550168a5b8bbeca2e1f024b94ac6d426
