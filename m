From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proofgeneral: revert bad modification from previous commit
Date: Thu, 25 May 2017 19:52:11 +0000
Message-ID: <26095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26095
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in:
https://github.com/NixOS/nixpkgs/pull/25905

I had mistakenly removed the `pg.patch` file thinking it was unneeded anymore, failing to realize the stable derivation still used it.

This reverts this file deletion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26095
base-commit: 80918692e1d865e75cb2286705d392f12829f728
