From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost-headers: fix hardcoded hash
Date: Tue, 12 Nov 2013 22:29:42 +0000
Message-ID: <1209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1209
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boost-headers has the hash of 1.54 or so hardcoded, which breaks now that we use 1.55.

Just use the src from boost itself instead...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1209
base-commit: 868fa84e3a1425be744fb757ae7fc62ac506e3ab
