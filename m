From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Ensure that we can evaluate the platform attribute of ocaml packages.
Date: Sun, 13 Mar 2016 19:15:28 +0000
Message-ID: <13897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13897
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change ensure that we can evaluate all ocaml packages meta data, even when the interpreter does not have the meta data information.

(extracted from #10851)

cc @z77z, @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13897
base-commit: ef7d2c0ecfee913058da0e82ded47d9b9596a31d
