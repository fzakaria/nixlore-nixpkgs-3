From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Link against lua correctly
Date: Thu, 12 Feb 2015 01:03:04 +0000
Message-ID: <6311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6311
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only `liblua.5.2.3.dylib` is produced on Darwin and as far as I can tell this solution should work for Linux too

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6311
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
