From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: s/pkgs.fedoraproject.org/src.fedoraproject.org/
Date: Thu, 08 Feb 2018 21:50:18 +0000
Message-ID: <34754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34754
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream killed the pkgs server but src continues to serve up the exact same content, so we can just point there and all hashes should be unchanged.

see also #34750 

(morally a cherry-pick of dfd300c81dfb7292d26cfbce3df9717ea408e410)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34754
base-commit: 8f08cc48a900edc2557abc04041fe0092163d1d9
