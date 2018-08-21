From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mono5.x: mark mono >= 5 broken on aarch64
Date: Tue, 21 Aug 2018 18:43:56 +0000
Message-ID: <45436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45436
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`mono` >= 5 has been broken for aarch64 on hydra since at least 2017-07-06. Looks like it never built.
Let's stop wasting hydra and ofborg resources on pointless rebuilds.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45436
base-commit: 1816f09f00b830729924adad92ace44363110c6a
