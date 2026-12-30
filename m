From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/fuse: re-add fusermount as an alias for fusermount3
Date: Wed, 30 Dec 2026 15:07:10 +0000
Message-ID: <609467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609467
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230150710.1bPIIGmTptKfAcfAnXu1gsOy_JqU6GWwj8CIyzghMKQ@z>

Avoids unnecessary breakage from https://github.com/NixOS/nixpkgs/pull/578828. If fuse refers to fuse3, fusermount should refer to fusermount3.

Debian and Ubuntu do this, so it should be safe.

Tested on my machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609467
base-commit: be8af2d8da31fd1e3b247733c60574368781f5b4
