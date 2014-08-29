From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable NFC on 3.17 or above
Date: Fri, 29 Aug 2014 05:49:50 +0000
Message-ID: <3846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3846
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should only be temporary, but there's a bug in the 3.17 rc1 and rc2 that leads to cyclic module dependencies and a segfault during the build process.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3846
base-commit: e0e65cbf8e4ce940c67b5d0fb0d349758230119e
