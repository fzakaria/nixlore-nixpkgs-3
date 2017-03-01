From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Use_EnvironmentFile_instead_of_Environment_in_syste?= =?utf-8?q?md_units._Closes_#=E2=80=A6?=
Date: Wed, 01 Mar 2017 15:45:13 +0000
Message-ID: <23337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23337
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…22829.

This is the simplest solution I could come up with.

We could also add an if-statement and only write environment files if the line would be longer than 2048, but then we'd introduce a potentially untested branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23337
base-commit: 4eca30148fa4fa9784df59f163e4367f663c729d
