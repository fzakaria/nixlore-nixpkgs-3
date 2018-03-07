From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openldap: Fix test
Date: Wed, 07 Mar 2018 23:15:21 +0000
Message-ID: <36459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36459
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing OpenLDAP test

The timings were just unfortunate, `systemctl status` returns 3, not 0, during service startup.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36459
base-commit: b778e99fc38ccaacb4b6d05db9533f46f0e0f891
