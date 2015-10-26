From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: updated a patch for Darwin
Date: Mon, 26 Oct 2015 11:59:44 +0000
Message-ID: <10621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10621
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 
Fixed the patch failed to apply to OpenSSL 1.0.1p. That prevented bootstrapping from staging branch on Darwin platform. FYI, the patch removes `-arch x86_64`.
#10269 may relate to this.

Tested on OS X 10.11, staging branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10621
base-commit: 1d640f029f3c9de3d049f0c0a9b7280592fce5db
