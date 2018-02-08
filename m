From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: s/pkgs.fedoraproject.org/src.fedoraproject.org/
Date: Thu, 08 Feb 2018 21:40:34 +0000
Message-ID: <34750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34750
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream killed the pkgs server but src continues to serve up the exact same content, so we can just point there and all hashes should be unchanged.

Making a PR rather than submitting directly to master so people can eyeball to make sure I haven't screwed anything up.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34750
base-commit: 693ab60bb4f7e2cf542cd87f23cfd4b0bf5d110a
