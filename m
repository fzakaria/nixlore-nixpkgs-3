From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/postfix: add missing setgid wrapper
Date: Wed, 13 Nov 2019 15:33:40 +0000
Message-ID: <73348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73348
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically an alias for a special case of postqueue, which already has a setgid wrapper.  Would be silly to allow postqueue -p but not mailq.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73348
base-commit: a95e0ac8e4d303854e2aa69c2866e4f742637c63
