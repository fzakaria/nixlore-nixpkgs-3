From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Fully declarative modules
Date: Wed, 07 May 2014 22:07:12 +0000
Message-ID: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on top of #2540, this allows modules to specify the path of the nixpkgs lib to be used for the evaluation. In addition, if a nix with https://github.com/NixOS/nix/commit/c273c15cb13bb86420dda1e5341a4e19517532b5 is used, they can also specify the scope to use when importing modules, which in conjunction with https://github.com/NixOS/nix/commit/62a6eeb1f3da0a5954ad2da54c454eb7fc1c6e5d allows the nix path to be set for the module evaluation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2563
base-commit: b3cfb9084b3860852581be235aea90540a5302d4
