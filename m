From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos avahi-daemon: add new option declarations
Date: Mon, 21 Dec 2015 17:24:04 +0000
Message-ID: <11869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11869
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new option declarations to control what information is published
by the avahi-daemon. The default values are chosen to respect the
privacy of the user over the connectivity of the system.

Link cups browsed daemon to reload or exit with the avahi-daemon.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11869
base-commit: 0cd13e6b7bb6c7fd3a5a13e3c4dbd92102863165
