From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Enable /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 00:41:45 +0000
Message-ID: <5819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5819
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whether to enable /etc/rc.local compatibility.
In order to have a command or program run when the NixOS boots,
you can add commands to the /etc/rc.local file.

Make sure to chmod +x /etc/rc.local and begin it with `#!/bin/sh -e`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5819
base-commit: 412cb5a3a2415fa0343f5689c9f42a87548c7b35
