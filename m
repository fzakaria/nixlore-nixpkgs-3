From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kodiPlugins.pvr-hts: init at 2.1.18
Date: Mon, 30 Nov 2015 22:38:31 +0000
Message-ID: <11369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11369
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP: Add Tvheadend HTSP PVR client addon for Kodi.

cc @edwtjo @domenkozar (as kodi maintainers):  this is working but I'm using that symlink trick as it searches for the addon .so in the lib dir from the original non-wrapped kodi. Any suggestion how to workaround this more cleanly?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11369
base-commit: 0a745f5dd20f3277c78a7deff875bc6954d2ed59
