From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtikz: update to Qt5; remove ktikz
Date: Sun, 19 Feb 2017 11:32:28 +0000
Message-ID: <22991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22991
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr : upstream supports qt5 qtikz but not KDE5 ktikz.
As the applications are identical except for their KDE suport,
I just drop ktikz in favor of qtikz.

closes #22961

/cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22991
base-commit: a452714799b36fae4c34e7167122d2b26ff07747
