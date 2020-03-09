From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] sit: mark as broken
Date: Mon, 09 Mar 2020 02:31:44 +0000
Message-ID: <82106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82106
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependencies in the Cargo.lock fail to build due to mutable self borrows.

Backport of https://github.com/NixOS/nixpkgs/pull/82018

ZHF: https://github.com/NixOS/nixpkgs/issues/80379

(cherry picked from commit a2514c22a8054b85b5123bf5a35891e7c2177ca4)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82106
base-commit: 30cd233df1f51491e1d4104f46359a557ea8e76f
