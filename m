From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Haskell optional separate bin output
Date: Fri, 29 Mar 2019 08:14:33 +0000
Message-ID: <58525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58525
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit adds most minimal separate output support (by not trigger recompilation on generic builder).

The second commit proves it's already useful.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58525
base-commit: 823107038bdc66d6868b4469fb19573ef8cd7c17
