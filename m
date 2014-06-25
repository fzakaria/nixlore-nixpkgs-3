From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust: Update to current git version.
Date: Wed, 25 Jun 2014 23:56:08 +0000
Message-ID: <3084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3084
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to current git version (there are already significant differences from 0.10).
- Simplify stage0 snapshot checksum (the name is the sha1).
- Don't strip the snapshot since this breaks it.

Tested on Linux with a simple program.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3084
base-commit: 32bca3976f0369d1ee8442e307ddcce6368199b8
