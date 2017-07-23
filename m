From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] accelio: Remove
Date: Sun, 23 Jul 2017 14:49:13 +0000
Message-ID: <27582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27582
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Accelio only seems to work with Kernel 4.2.
We do not have a 4.2.x kernel anymore and even kernel.org does not offer it.

###### Things done

- Removed all references to Accelio
- Had to alter `ceph`, which is marked as broken anyways

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27582
base-commit: 407acb80fc0890e62597e170cc00d9e873e37e34
