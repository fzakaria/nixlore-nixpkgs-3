From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: remove 4.7
Date: Tue, 25 Oct 2016 01:35:17 +0000
Message-ID: <19841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19841
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #19822 
###### Motivation for this change

Linux kernel 4.7 has been EOL'd.

Since we always keep the set of upstream maintained kernels, this one needs to go.
Note that `grsecurity` still pulls `4.7.10` because those folks have yet to release a `4.8.x` patch.
Since we generally keep `grsecurity` up-to-date, it will eventually switch to 4.8 I presume.
Still pinging @joachifm to make him aware.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19841
base-commit: a057dfc57fc91c252a60ae578ed17e24e1b5512d
