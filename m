From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zerotierone: hardcoded path fix
Date: Sun, 28 Feb 2016 03:21:08 +0000
Message-ID: <13530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13530
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New code in zerotier 1.1.4 broke the previous substitution where we refer to the correct path for "ip".

This should allow zerotier to correctly set the interface IP address when connecting to a network.

cc @sjmackenzie @zimbatm @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13530
base-commit: bc4dbca2b3dcfb95629319447173183dadd2a1c2
