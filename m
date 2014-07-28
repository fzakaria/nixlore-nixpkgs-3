From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Made fetchgit with leaveDotGit deterministic
Date: Mon, 28 Jul 2014 07:40:12 +0000
Message-ID: <3392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3392
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a few files containing timestamp, so we now remove them.

It shouldn't be a problem for logs. However, index might be. Anyway,
that's better than nothing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3392
base-commit: 5f01cc70d3a65a4d904a2040343ca5bfdfbaaff3
