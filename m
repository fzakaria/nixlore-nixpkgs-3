From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dockerTools: disable compression in tarsum.go
Date: Sat, 02 Jul 2016 06:23:28 +0000
Message-ID: <16660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16660
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, tarsum would compress the (discarded) tarball produced.
That's a waste of CPU, and a waste of time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16660
base-commit: 5356154366b9a7cbc2cc61c7a22ada604752ba38
