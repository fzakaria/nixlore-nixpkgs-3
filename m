From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Do not trim trailing whitespace in patch files
Date: Thu, 12 Jan 2017 22:49:10 +0000
Message-ID: <21844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21844
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The automatic removal of trailing whitespace can cause trouble when working on a patch file. It can lead to hunks not being applied anymore.

This change switches it off for files ending in `.diff` and `.patch`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21844
base-commit: befc29454b6057969ebfc3cbd338c2e55d94114f
