From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dunst: allow user configuration (fixes #5222)
Date: Mon, 22 Dec 2014 17:17:48 +0000
Message-ID: <5438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5438
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit eliminates a patch which hard-coded an example configuration file as the program's default settings and prevented the program from reading a user's configuration file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5438
base-commit: e93c528a01af57caa1371c660a95be42f8e9411b
