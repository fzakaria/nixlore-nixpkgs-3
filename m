From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cups-filters: add all needed execve runtime paths
Date: Mon, 12 Nov 2018 17:12:22 +0000
Message-ID: <50277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50277
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise cupsd reports errors that e.g. `gs` cannot be
found (provided it’s not available in the system closure PATH).

- [x] tested on NixOS with the cups module

cc @jgeerds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50277
base-commit: 3ec657ab0c4bc271e685f9be025b2c17df83ba22
