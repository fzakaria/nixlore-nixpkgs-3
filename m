From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: criu package requires CONFIG_CHECKPOINT_RESTORE kernel option to work
Date: Fri, 05 Sep 2014 21:22:09 +0000
Message-ID: <3982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3982
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To enable CONFIG_CHECKPOINT_RESTORE we need to enable CONFIG_EXPERT as well.

Enabling CONFIG_EXPERT leads to many configuration changes. The attempt to do this is documented in the following PR: https://github.com/NixOS/nixpkgs/pull/3545

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3982
