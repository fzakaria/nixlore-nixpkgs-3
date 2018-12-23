From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udisks1: drop lvm2 support, fix build
Date: Sun, 23 Dec 2018 23:53:27 +0000
Message-ID: <52746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52746
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent lvm2 upgrade broke the build. According to fedora, upstream recommends
against using lvm2 support.

Note, we still need lvm2 as a dependency as it contains devmapper.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52746
base-commit: 75436c960ce5a57d6866c035f2b6652ece047ce4
