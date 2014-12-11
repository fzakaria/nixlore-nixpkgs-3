From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keeping gradle updated
Date: Thu, 11 Dec 2014 03:25:06 +0000
Message-ID: <5290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5290
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now a difference from 2.1 in terms of how JNI (native plugins) work, so we should try to stay current.

As always, packages using older versions of gradle will work through gradle wrapper scripts.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5290
base-commit: 27281f660c5f8ea589f13e5d40494228d174e79a
