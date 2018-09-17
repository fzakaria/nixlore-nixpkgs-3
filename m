From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exim: enable LMTP support
Date: Mon, 17 Sep 2018 20:09:13 +0000
Message-ID: <46800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46800
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables support for the LMTP transport.
Since no additional dependency is required to activate this feature, I propose to enable it by default.

Builds and runs on NixOS.
It would be nice to back-port this to `release-18.09` too.

CC: @4z3 (Exim package maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46800
base-commit: 5f2eacccf61c5535453a8160be3da643f319875e
