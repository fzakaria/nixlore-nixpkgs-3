From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix Python 3.{2,3,4} on Darwin.
Date: Wed, 09 Jul 2014 04:18:31 +0000
Message-ID: <3217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3217
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the `-lcrypt` linker flag when compiling under Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3217
base-commit: 1e5528c15ae9503c271b89dd4780167a369747c9
