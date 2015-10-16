From: "atanasi" <atanasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bcprov: init at 1.53, bcpkix: init at 1.53, portecle: init at 1.9, android-backup-extractor: init at git-2015-06-12
Date: Fri, 16 Oct 2015 20:05:53 +0000
Message-ID: <10424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10424
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on Linux x86_64.
Seems to work.
This compiles the Bouncy Castle cryptographic libraries from the source, instead of using pre-compiled binaries.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10424
base-commit: fe6226af8ac1dc65c554664a7e2f9cbd9fe1bb47
