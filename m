From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell with `jre` pulls `jdk`
Date: Wed, 25 Jan 2017 17:59:01 +0000
Message-ID: <22140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22140
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That means that your closure when depending on e.g., `openjdk` is actually _smaller_ than when you depend on `jre`, despite the latter ostensibly being a trimmed-down version of the former.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22140
