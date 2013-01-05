From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add XBMC version 11
Date: Sat, 05 Jan 2013 21:22:01 +0000
Message-ID: <246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit ecf27c8ce8144e5a2fbeee5489dcf93a24760f5b changes utils.sh in build-support, and so a lot of things get recompiled.
That diff was mentioned in the mailing list several months ago but wasn't merged in.
This time XBMC's configure won't work without it.

Nix-expression for XBMC was tested (by hand that is) on a x86_64 machine with all possible *Support flags combinations. Runs fine on a ASRock ION 330 HTPC.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246
base-commit: e2d6154fff01d61f8338487d2836bd1d1d1fd74c
