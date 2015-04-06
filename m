From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] socat: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 15:32:50 +0000
Message-ID: <7214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7214
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# checksec --proc socat
         COMMAND    PID RELRO             STACK CANARY           NX/PaX        PIE
           socat  13035 Full RELRO        Canary found           NX enabled    PIE enabled 
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7214
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
