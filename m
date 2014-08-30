From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnsmasq: Replace deprecated ensureDir with mkdir.
Date: Sat, 30 Aug 2014 14:22:17 +0000
Message-ID: <3874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3874
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eliminates a warning during build

```
warning: ‘ensureDir’ is deprecated; use ‘mkdir’ instead
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3874
base-commit: 032e93b9ab80bfb47b2ebc34bda438857d416499
