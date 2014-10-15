From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thunderbird-bin: update to version 31.2.0
Date: Wed, 15 Oct 2014 13:50:39 +0000
Message-ID: <4543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4543
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch, auto-generated hashes are stored in a separate file. We can safely edit default.nix.
Now we use sha1 hashes provided by Mozilla, so that downloading sources is no longer required to update the Nix expression.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4543
base-commit: 1b68c7b1345b7e41114dfac369a6283a697add59
