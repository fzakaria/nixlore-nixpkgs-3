From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Wed, 31 May 2017 14:07:00 +0000
Message-ID: <26275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also updates beta, nightly, nightlyBin, and bootstrap compilers.
Also consolidates logic between bootstrap and nightlyBin compilers.

I have successfully compiled the various rustcs (on NixOS only), but haven't done any further testing of the resulting binaries. Please review and/or try it out!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26275
base-commit: 1ff5f6c4aa168a012004eeafbc5b24031fec425d
