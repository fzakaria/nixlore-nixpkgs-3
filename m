From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang_35 doesn't build with nixpkgs head
Date: Sat, 04 Jun 2016 11:51:34 +0000
Message-ID: <15974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15974
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to build clang_35 with nixpkgs HEAD (8cb37c1) fails.

The build log: https://gist.github.com/dfc251b8e897f4810f0d35e4f1c3b816
### Steps to reproduce

`nix-shell -p clang_35`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15974
