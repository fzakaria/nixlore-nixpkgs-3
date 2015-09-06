From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update iodine's ifconfig path patch
Date: Sun, 06 Sep 2015 18:11:37 +0000
Message-ID: <9684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9684
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something changed but now we can pass a #define directive via the
CFLAGS instead. Still need to patch the route path, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9684
base-commit: a56eed5405b254f4c2fd482bb438924f8e14a3ee
