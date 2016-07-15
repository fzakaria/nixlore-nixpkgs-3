From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sysdig: 0.9.0 -> 0.10.0
Date: Fri, 15 Jul 2016 08:51:14 +0000
Message-ID: <16979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16979
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated it to `0.10.0`, although there is already `0.11.0`.  The problem is that I could not get the build to work due to a dependency on `jq` and a missing `compile.h` header.

Seems like https://github.com/draios/sysdig/issues/626 is the reason.  If somebody knows how to fix this in the nix build, bumping to `0.11.0` would be even better.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16979
base-commit: 5eaeb97a4629cf81821fb02f607b92739d8c2a3f
