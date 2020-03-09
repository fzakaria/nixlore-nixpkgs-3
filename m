From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] polkadot: upgrade cargoSha256 and add maintainer note
Date: Mon, 09 Mar 2020 04:03:57 +0000
Message-ID: <82120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82120
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the package is broken and does not build, we can still recompute the
cargoSha256 for https://github.com/NixOS/nixpkgs/issues/79975. I attempted to upgrade to the latest release, but that doesn't
build either.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82120
base-commit: 3444075cd36fafb6aeecc6e86dd7e1c443228d4b
