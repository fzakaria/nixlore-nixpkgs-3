From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] pounce: 1.0p1 -> 1.1 to fix build
Date: Sat, 28 Mar 2020 01:26:08 +0000
Message-ID: <83558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83558
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `source` is failing to fetch on 20.03, but fortunately the upgrade greatly
simplifies it. Backporting https://github.com/NixOS/nixpkgs/pull/79859

CC @NixOS/nixos-release-managers @edef1c @alyssais

ZHF: #80379

(cherry picked from commit 88e4258df4056a962e26ddaf6093962e30337533)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83558
base-commit: 348880312e4e7f7c82a75080edd78df53be4bbe6
