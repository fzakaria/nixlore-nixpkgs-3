From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/resolvconf: Remove useHostResolvConf option
Date: Tue, 04 Feb 2020 23:30:15 +0000
Message-ID: <79243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79243
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Never had any effect. Fixes https://github.com/NixOS/nixpkgs/issues/74028

###### Things done

- [x] Tested that an explanatory error is produced when this option is defined

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79243
base-commit: b4cc4139284e2cd73ed5c19761b081bebc6d51db
