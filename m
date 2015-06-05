From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc has a hidden run-time dependency on binutils
Date: Fri, 05 Jun 2015 15:34:35 +0000
Message-ID: <8192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8192
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc won't work without `binutils` and currently users have to install that package to compile. This should be fixed or documented.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8192
