From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pipelight: Add support for 32 bit linux.
Date: Sun, 26 Jul 2015 13:41:55 +0000
Message-ID: <9000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9000
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done so by using the 32 bit stdenv as the requirement
of this package was to be provided with a 32 bit
compiler.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9000
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
