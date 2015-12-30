From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/setup.sh: don't skip post-hooks
Date: Wed, 30 Dec 2015 10:25:04 +0000
Message-ID: <12032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12032
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far if no configure script is found or no makefile, the rest of the phase is skipped, _including_ post-hooks. I find that behavior unexpected/unintuitive.

Any comments? I'll wait for other mass-rebuild stuff to push this to staging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12032
base-commit: b6c06e216bb3bface40eb8ea6576b25f9b2971dd
