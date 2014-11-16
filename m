From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] remove gcc 3.3 and snx ("SSL Network Extender")
Date: Sun, 16 Nov 2014 13:59:54 +0000
Message-ID: <5004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5004
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SNX is the only package that I could find to depend on GCC 3.3, and it appears to be rather obscure.

SNX seems to be pretty obscure and was added and later disowned by @peti. It does not build in the current form but does when adjusting the hash.

I plan to merge (remove) this if there is no request to the contrary within 7 days.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5004
base-commit: 1dfd467c1476d57cf218bad20148d194099c253f
