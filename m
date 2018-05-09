From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] generic-stack-builder: attempt to add propagation
Date: Wed, 09 May 2018 20:49:25 +0000
Message-ID: <40248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40248
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to fix #40039.

This adds a shellHook to handle propagated dependencies like that seen
in #40039 where gpgme needed libgpg-error.

Not sure if this is the correct way to do it, but this was my best attempt at it.

/cc @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40248
base-commit: 8a98cf97e92cecba4feda766f4b7ac36cd82f8ea
