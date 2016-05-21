From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Manual: Explicitly mark commands that require to be run as root
Date: Sat, 21 May 2016 00:15:21 +0000
Message-ID: <15589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15589
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This differentiates commands listed in the manual between requiring root and non-root. This means commands that require to be run as root are prefixed with `#` and the remaining commands are marked with `$`.

This documentation style has been observed in similar projects like the [Archlinux Wiki](https://wiki.archlinux.org/index.php/Help:Style#Command_line_text) and makes reading the documentation easier.

Implements #15073 (also see there for more discussion).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15589
base-commit: 8479e0ad84dbb79450afea9087bda0169891c35c
