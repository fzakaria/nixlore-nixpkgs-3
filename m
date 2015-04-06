From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ntp: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 15:29:33 +0000
Message-ID: <7212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7212
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
         COMMAND    PID RELRO             STACK CANARY           NX/PaX        PIE
            ntpd    500 Full RELRO        Canary found           NX enabled    PIE enabled  
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7212
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
