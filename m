From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update to latest org-trello stable (0.6.9.3)
Date: Sun, 22 Mar 2015 09:55:40 +0000
Message-ID: <6930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6930
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello.

Built locally without problems.
``` sh
# tony at myrkr in ~/repo/perso/nixpkgs on git:update-org-trello-derivation o [11:02:48]
$ git log | head -5                                                                                                                                                                                                                                                                                      ~/repo/perso/nixpkgs
commit 412379223947b4c18203085cff583be9495eb233
Author: Antoine R. Dumont <antoine.romain.dumont@gmail.com>
Date:   Sat Mar 21 19:06:35 2015 +0100

    Update to latest org-trello stable (0.6.9.3)

# tony at myrkr in ~/repo/perso/nixpkgs on git:update-org-trello-derivation o [11:02:54]
$ nix-build -A emacs24PackagesNg.org-trello                                                                                                                                                                                                                                                              ~/repo/perso/nixpkgs
/nix/store/zd0xy78fi8ms3f4fmh57wbnc94wvnbqp-emacs-org-trello-0.6.9.3

# tony at myrkr in ~/repo/perso/nixpkgs on git:update-org-trello-derivation o [11:03:06]
$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6930
base-commit: 6a7875fe3969db2191bd93e0a170d340a4a065ab
