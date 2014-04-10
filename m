From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added a fixed time using libfaketime to stdenv.
Date: Thu, 10 Apr 2014 08:44:07 +0000
Message-ID: <2196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2196
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is experimental, for review only.  I'd like feedback on 

1) where to put the libfaketime dependency
2) whether we can put libfaketime on tarballs.nixos.org since github will only serve over ssl and we can't use that for bootstrap binaries
3) How to avoid the use of eval in setup.sh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2196
base-commit: e35c2f6d4c8467de94afcf9187c97730341c30ab
