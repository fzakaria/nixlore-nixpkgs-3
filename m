From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xquartz: 1.14.6 -> 1.17.2
Date: Wed, 05 Aug 2015 18:43:56 +0000
Message-ID: <9126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9126
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates our `xquartz` from 1.14.6 to 1.17.2 - which now matches our packaged version of `xorgserver` on Linux.

This will cause some mass rebuilds due to the removal of a `libpciaccess` patch that's no longer needed.

/cc @gridaphobe @pikajude @copumpkin @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9126
base-commit: 926f073f55e7b662dcc26165465267c373c8d17e
