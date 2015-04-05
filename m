From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postfix28 and postfix211: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Sun, 05 Apr 2015 17:31:30 +0000
Message-ID: <7189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./virtual
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./master
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./discard
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./trivial-rewrite
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./pipe
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./error
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./spawn
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./tlsmgr
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./anvil
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./postscreen
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./scache
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./nqmgr
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./smtpd
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./qmqpd
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./local
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./cleanup
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./qmgr
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./proxymap
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./pickup
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./lmtp
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./bounce
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./dnsblog
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./smtp
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./verify
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./flush
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./tlsproxy
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./oqmgr
Full RELRO      Canary found      NX enabled    PIE enabled     RPATH      RUNPATH      ./showq
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7189
base-commit: ee99afe1064faff898c12c9b56df8c9a56cb5849
