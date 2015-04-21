From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix hash of eclipse_sdk_442_hash 32bit
Date: Tue, 21 Apr 2015 17:39:37 +0000
Message-ID: <7500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7500
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install https://github.com/NixOS/nixpkgs/pull/6648 on 14.12 32 bit, and got a hash error on the .tar.gz.  Full error: https://github.com/NixOS/nixpkgs/pull/6648#issuecomment-94870477
The odd thing is that neither of the hashes from the error are in the original .nix.

This PR builds and runs here.

I also don't understand how the hash of this PR can be of a different length, without a compiler error.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7500
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
