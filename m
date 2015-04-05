From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Sun, 05 Apr 2015 17:34:16 +0000
Message-ID: <7190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# checksec --file /nix/store/[hash]-nginx-1.6.2/bin/nginx
RELRO           STACK CANARY      NX            PIE             RPATH      RUNPATH      FILE
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      /nix/store/[hash]-nginx-1.6.2/bin/nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7190
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
