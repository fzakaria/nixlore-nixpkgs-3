From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.setuptoolsTrial: make twisted overridable
Date: Wed, 27 Jan 2016 20:57:11 +0000
Message-ID: <12650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12650
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows matrix-synapse and tahoelafs to share this package, despite relying on incompatible Twisted versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12650
base-commit: 71a4d369832e54cb8bb732c97d1773eb14ed4bd6
