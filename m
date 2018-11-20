From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-manual-combined: fix typo causing build failures
Date: Tue, 20 Nov 2018 15:42:47 +0000
Message-ID: <50843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50843
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression from #49742. Invalid XML causes the manual to not build, leading to many broken derivations.

(FYI @FRidh / @timokau original author/committer.)

###### Motivation for this change

https://hydra.nixos.org/eval/1490725 shows +307 broken jobs. Many are caused by this typo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50843
base-commit: 64da5fcfac83a0b686ffd1d7ebc91cdb8685a12c
