From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove hostname checking to allow more options than are built in.
Date: Sat, 28 Dec 2013 21:23:22 +0000
Message-ID: <1417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1417
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows one to change ports and add options as needed without having to rewrite the entire shellinabox configuration system. It's a hack that should be removed once shellinabox configuration is improved.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1417
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
