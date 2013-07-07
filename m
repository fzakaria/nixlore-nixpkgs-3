From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aescrypt: fix build on darwin
Date: Sun, 07 Jul 2013 09:16:37 +0000
Message-ID: <725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/725
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add libiconvOrEmpty to build inputs
- add '-liconv' to LDFLAGS

Fixes http://hydra.nixos.org/build/5450475

---
GitHub: https://github.com/NixOS/nixpkgs/pull/725
base-commit: be2dfd1b7225f96de63094ae2ea34b7bf787d5d0
