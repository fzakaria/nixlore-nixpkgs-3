From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python-packages networkx: 1.9.1 -> 1.10
Date: Sat, 15 Aug 2015 08:41:58 +0000
Message-ID: <9256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9256
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

20 / 2079 tests failed with both py27 and py34.
networkx is compatible with other python version than py27, so I removed
the disabled flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9256
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
