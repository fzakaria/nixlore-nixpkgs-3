From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add system.copySystemNixpkgs nixos option
Date: Tue, 11 Jul 2017 21:12:35 +0000
Message-ID: <27313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27313
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option copies the version of nixpkgs that was used to build the system to
the system path. This is useful for two reasons:

* it allows for reproducing a given system state
* you can easily keep the nixpkgs version that your user uses and that the
  system uses in sync

---

If no one disagrees, I will merge this in 2 weeks (2017-25-07).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27313
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
