From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modules/filesystems: disallow non-empty fstab fields
Date: Tue, 14 Feb 2017 21:21:49 +0000
Message-ID: <22803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22803
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was possible to pass empty strings / strings with only separator characters;
this lead to broken fstab formatting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22803
base-commit: f56fa4824a3ebb79c797e83dda4eb6fb3f0dcee0
