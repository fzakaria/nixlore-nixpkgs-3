From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hoogle files are generated correctly with ghc 7.10.1, hipbot builds correctly
Date: Sun, 21 Jun 2015 05:35:58 +0000
Message-ID: <8441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8441
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested the Hoogle files are built correctly locally and was able to use the new `withHoogle` to get a working local Hoogle instance running. No reason we should continue to not generate them by default.

https://github.com/purefn/hipbot/issues/1 has been fixed for quite a while now as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8441
base-commit: d7615af947c19f3a4fabe9d7901fb4e95c008d1c
