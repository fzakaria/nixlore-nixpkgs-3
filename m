From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphene-hardened-malloc: constrain platforms to x64 linux
Date: Sat, 05 Oct 2019 10:44:42 +0000
Message-ID: <70449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70449
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build error on i686:

> util.h:39:18: error: '__int128' is not supported on this target
  typedef unsigned __int128 u128;

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70449
base-commit: 99df63be0a5fc3623a9953188f2700b44898fec7
