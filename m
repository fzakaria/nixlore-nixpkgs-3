From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] darktable, wireshark: Fix documentation installation directory
Date: Mon, 23 Mar 2020 22:16:32 +0000
Message-ID: <83248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83248
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes documentation directory. Before the documentation files for these packages would end up directly inside `/share/doc` and now they are placed in `/share/doc/${pname}`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83248
base-commit: 05096867a5eeab95310b3dee408fe6802ba9e26b
