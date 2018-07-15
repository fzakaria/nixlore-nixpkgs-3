From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Move note from COPYING into new file COPYING-NOTICE
Date: Sun, 15 Jul 2018 17:58:33 +0000
Message-ID: <43575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43575
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves the note - which says that the license in
COPYING does not apply to packages built by the Nix
Packages Collection and some other files - into a
seperate file COPYING-NOTICE.

###### Motivation for this change
This has the advantage that the licence containt in
COPYING can be detected by programs automatically with
high accuracy. GitHub uses such programs to show the
license of projects on their start pages.

This was discussed in issue #25705.

cc @copumpkin, @c0bw3b

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43575
base-commit: 98792fe35152d3470929b40ad83359b605233a76
