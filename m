From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Removes python 2.7 block in favor of "disabled"
Date: Mon, 06 Apr 2015 18:51:28 +0000
Message-ID: <7219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7219
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the `optionalAttrs` block for python 2.7 and instead adds `disabled = ! isPy27` for all packages inside the block. As requsted in #7218.

Also removes comments regarding this block.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7219
base-commit: 6566738b2980a9f45f7ff4316647d752640f21dd
