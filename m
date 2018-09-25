From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qboot: 20150603 -> 20170330, fix build
Date: Tue, 25 Sep 2018 20:15:34 +0000
Message-ID: <47364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47364
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF #45960. Didn't build.
Switch back to original upstream repo which is more recent than the fork we used. Bump and fix build.

###### Things done

- [x] built in a sandbox on NixOS
- [x] firmware boots a kernel in qemu

---
(listed maintainer: tstrobel, no github account given)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47364
base-commit: 4b1ffa0b00ec1d45df523b720786e2ae78de210c
