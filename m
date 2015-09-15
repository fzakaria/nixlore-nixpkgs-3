From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python-packages multiprocessing: remove package
Date: Tue, 15 Sep 2015 11:28:09 +0000
Message-ID: <9873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9873
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multiprocessing is a backport for Python 2.4 and 2.5. Both versions are
not supported on Nix. This removes the multiprocessing package.
cc @layus 

Furthermore, dependency of inginious on multiprocessing is removed. Issue upstream:
https://github.com/UCL-INGI/INGInious/issues/73

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9873
base-commit: 1e24c18d18a82610cefa246435ae91be4a0b1449
