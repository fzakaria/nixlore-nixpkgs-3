From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmpwatch: add fuser support
Date: Sat, 20 Jul 2019 13:49:53 +0000
Message-ID: <65170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65170
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unlocks the option `--fuser` which checks if files are in use by
other processes before deleting them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65170
base-commit: 8a2c18299cec7372081ae5758aefb5dcffcc4b73
