From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: don't complain about configure script not existing
Date: Thu, 31 Mar 2016 07:02:07 +0000
Message-ID: <14335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14335
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, since 89036ef76ab09a, when a package doesn't include a configure script, the build complains with:

```
grep: : No such file or directory
grep: : No such file or directory
```

I believe this change should fix that, though I'd like fore someone to confirm.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14335
base-commit: 5982591afc07480808d9c71a5b97463fc4cc9943
