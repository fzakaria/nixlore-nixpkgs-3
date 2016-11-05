From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Locales: C.UTF-8 is not available
Date: Sat, 05 Nov 2016 17:13:09 +0000
Message-ID: <20192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20192
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The C.UTF-8 locale is missing (`locale -a`). We do have lots of other UTF-8 locales, but those are all country specific.

- https://sourceware.org/glibc/wiki/Proposals/C.UTF-8
- https://lists.fedoraproject.org/pipermail/glibc/2015-September/000081.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20192
