From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] at-spi2-core: propagate glib and dbus
Date: Mon, 20 Jan 2020 18:18:30 +0000
Message-ID: <78120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78120
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both libraries are in the pkgconfig `Requires` field and are needed by
all downstream dependencies of this library.

Fell out of https://github.com/NixOS/nixpkgs/pull/78051

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78120
base-commit: cdfb32d17a988c9fe2952c586f7ea8c2b6ca7115
