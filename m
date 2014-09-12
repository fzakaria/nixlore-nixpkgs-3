From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbus_python: Add missing isPyPy argument.
Date: Fri, 12 Sep 2014 00:26:43 +0000
Message-ID: <4044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4044
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a bug introduced in 2632afa13121bdce1f6d8e9dcfdf754b0fe0b669.

When running nix-env -qaP

```
error: anonymous function at /root/nixpkgs/pkgs/development/python-modules/dbus/default.nix:1:1 called without required argument `isPyPy', at /root/nixpkgs/lib/customisation.nix:58:12
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4044
base-commit: 5e43f1434db71cba3df4a8f15690f4ae8698c20b
