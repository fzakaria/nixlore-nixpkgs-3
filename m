From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Znapzend improvements
Date: Sun, 27 Oct 2019 11:37:24 +0000
Message-ID: <72080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72080
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Adds options `features.compressed` to use `-Lce` for sending and `features.recvu` to allow destination filesystems to be unmounted. See `man znapzend` for info on these features.
- Fixes the service timing out when starting when a destination host is offline.

Ping @lheckemann 

###### Things done

- [x] Made sure both commits have the intended changes in my local system

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72080
base-commit: d06a48139fd1538e2dedd6e3f6a98a41045644ed
