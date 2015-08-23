From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plan9port: 20140306 -> git-2015-06-29
Date: Sun, 23 Aug 2015 17:39:38 +0000
Message-ID: <9410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9410
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were already using snapshots, but development moved to github.
Also add "9" to $out/bin as it is the recommended practice, see
install.txt. Tested it on my system.
cc @ftrvxmtrx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9410
base-commit: 6b892be9a8689d157ebdeeda75dfe2957a02560b
