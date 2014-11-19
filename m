From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Checksum fixes
Date: Wed, 19 Nov 2014 12:49:30 +0000
Message-ID: <5046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5046
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages failed to build on my Hydra with 404/checksum invalid errors. The patches update, modernize and fix checksums for a part of them. I've tried to build all of them; haven't run, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5046
base-commit: 44628e9e90b680af5472c2655dfb2b4ec63ab1a6
