From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix trackpoint configuration on some systems
Date: Fri, 25 Jul 2014 11:28:12 +0000
Message-ID: <3370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3370
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path to configure trackpoint devices are not always the same:
- /sys/devices/platform/i8042/serio1/serio2 → with touchpad
- /sys/devices/platform/i8042/serio1 → without (or deactivated) touchpad
- /sys/devices/platform/i8042/serio4/serio5 → ThinkPad X100e, X121e, L520, E145

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3370
base-commit: 50510d1985e37cd7513464e9e308c0d1c24928de
