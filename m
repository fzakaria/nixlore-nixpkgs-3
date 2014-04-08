From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/avahi: Fix race condition on mDNS test
Date: Tue, 08 Apr 2014 17:43:53 +0000
Message-ID: <2173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2173
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #2172.

Before this patch, I manually restarted tests.avahi.i686-linux on my local Hydra 3 times and got 3 failures in a row.

After this patch, I manually restarted the same test 3 times and I got 3 successful runs in a row.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2173
base-commit: 95272dc61a4824554f3190d29fc10f240bad7667
