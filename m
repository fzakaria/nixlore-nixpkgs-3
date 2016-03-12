From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] suitesparse: darwin compatibility
Date: Sat, 12 Mar 2016 23:46:35 +0000
Message-ID: <13869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13869
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:

Built on platform OSX
###### More

There is no librt on darwin, so it must be disabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13869
base-commit: 423a65b0cd37107867d5b940b84c6990e55cd6ca
