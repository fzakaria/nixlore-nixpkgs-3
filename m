From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] linux-samus
Date: Sat, 23 Jan 2016 21:04:01 +0000
Message-ID: <12576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12576
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to build Raphael's version of linux kernel [1].
The only problem (I hope) should be a kernel config, which must include necessary options from Raphael's version and must pass NixOS assertions.
It'll take the time...

[1] https://github.com/raphael/linux-samus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12576
base-commit: e409d0fed3b5d50147b61b6d223d9aa272863485
