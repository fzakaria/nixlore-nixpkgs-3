From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix broken perl packages
Date: Tue, 03 Sep 2013 10:01:53 +0000
Message-ID: <906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/906
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to fix these packages to get Hydra to build.  I'm sure there are more broken perl packages, though.  `mirror://cpan/modules/by-module/xyz/` doesn't seem to keep anything but the latest version?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/906
base-commit: d5881add32601e63e3804ace11ce17e721980ea4
