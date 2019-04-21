From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "osinfo-db: 20190301 -> 20190319"
Date: Sun, 21 Apr 2019 13:08:19 +0000
Message-ID: <59958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59958
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#59626

It's breaking `libosinfo` test suite
```
/isodetect/haiku: **
ERROR:test-isodetect.c:414:test_one: assertion failed (shortid == info->shortid): ("haikur1beta1" == "haikunightly")
FAIL
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59958
base-commit: ea9161e0955fd9fcc330471464f24ebc4aedaae1
