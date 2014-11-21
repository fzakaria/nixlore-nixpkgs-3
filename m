From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "libdwarf: upgrade to the latest version"
Date: Fri, 21 Nov 2014 13:55:29 +0000
Message-ID: <5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5072
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#5065

@bosu, so sorry about this but this update breaks hhvm, the only user of libdwarf inside nixpkgs, could you please make another PR which tries to address that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5072
base-commit: 97f35cf29a1701c0ad53cdbdb2f67af44b8484a5
