From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: make ctrl-alt-del target configurable.
Date: Mon, 25 Jan 2016 17:28:31 +0000
Message-ID: <12612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12612
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently only allow upstream's default of "reboot.target" due to the
way the symlinks are initialized. I made this configurable similar to the
default unit.

I developed and tested this originally on 15.09, but the code on master applied cleanly and looks fine. I don't have a master-based environment around at the moment to test this explicitly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12612
base-commit: 9fb8020e4ec2e74e39a8f28dfb3ef18a70bd1eef
