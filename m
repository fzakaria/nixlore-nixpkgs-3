From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: fix shell on containers, preserve session
Date: Sat, 12 Apr 2014 11:14:48 +0000
Message-ID: <2215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2215
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this bug report https://bugzilla.redhat.com/show_bug.cgi?id=966807,
pam_loginuid has to be removed from pam for login shell in containers to work.

This should be fixed in systemd 209

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2215
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
