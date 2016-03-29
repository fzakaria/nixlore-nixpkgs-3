From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/35] gnome3.20: init at 3.20.0
Date: Tue, 29 Mar 2016 08:33:30 +0000
Message-ID: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having fun trying to package Gnome 3.20.

Issue: #14289

cc @lethalman 

---

To be done:
- [x] Aisleriot doesn't build ([upstream bug](https://bugzilla.gnome.org/show_bug.cgi?id=764305), but this is not blocking for us) : fixed by making a libcanberra version depending on `gtk+-3.20`
- [ ] Fix commits with `(todo)` in their message
- [ ] Enable Google authentication in evolution-data-server
- [ ] Make sure  the `nixos-rebuild` output depends on latest libraries:
  - no gtk 3.18
  - no gnome 3.18
  - latest clutter

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14290
base-commit: 13a1c7b8c1ae5c4558aa5dc3a173fb15d55d4656
