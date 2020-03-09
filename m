From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] btrfs-dedupe: remove broken and abandoned package
Date: Mon, 09 Mar 2020 04:37:05 +0000
Message-ID: <82124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82124
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was last released in 2017, and no longer compiles with the latest
Rust compiler. It has just 1 commit from someone other than the original author
and appears to be a dead project.

ZHF: https://github.com/NixOS/nixpkgs/issues/80379

Also removes a legacy cargo fetcher call for https://github.com/NixOS/nixpkgs/issues/79975

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82124
base-commit: 3f22f3a044c4e4d86d28b00d8fb26e9138db6576
