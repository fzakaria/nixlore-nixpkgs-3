From: "sfultong" <sfultong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] updating bitcoin and changing source location
Date: Sun, 22 Feb 2015 19:37:47 +0000
Message-ID: <6523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6523
X-GitHub-Login: sfultong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose we pull the source from bitcoin.org, since the sha256 sums that are GPG signed match the source packages on bitcoin.org, but not the packages on github.

See: 
  https://bitcoin.org/bin/bitcoin-core-0.10.0/SHA256SUMS.asc
  https://bitcoin.org/bin/bitcoin-core-0.10.0/bitcoin-0.10.0.tar.gz
  https://github.com/bitcoin/bitcoin/archive/v0.10.0.tar.gz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6523
base-commit: c00d36f6c1189a612b27a613f20af4f9b8993c79
