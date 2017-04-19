From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amdadl-sdk: 6.0 -> 10.2 (work in progress)
Date: Wed, 19 Apr 2017 21:19:01 +0000
Message-ID: <25037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25037
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to fix #25033 - package needs an update because version 6.0 is no longer available upstream.

I got a newer version to build, at least. But it doesn't seem to be working. I'm not sure because I'm not actually sure what `adlutil` is supposed to do. This doesn't look good though:

```
$ adlutil get
ADL Library not found!
ERROR: ADL Initialization error!
Press Enter to continue...
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25037
base-commit: 124c4b10c4d0df6ad061ee4951db49faae772241
