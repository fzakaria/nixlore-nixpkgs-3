From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Sun, 05 Apr 2015 17:22:18 +0000
Message-ID: <7188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7188
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# checksec --file /nix/store/y4bdpnhj5pv2yjp8y2c21hpiq1jbhhlg-php-5.4.39/bin/php-fpm
RELRO           STACK CANARY      NX            PIE             RPATH      RUNPATH      FILE
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      /nix/store/y4bdpnhj5pv2yjp8y2c21hpiq1jbhhlg-php-5.4.39/bin/php-fpm
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7188
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
