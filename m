From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gfortran: use version 8 by default to match our C and C++ compiler
Date: Sun, 06 Oct 2019 10:12:45 +0000
Message-ID: <70515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70515
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently updated to gcc 8.x, but our default Fortran compiler is still at
version 7.x. This causes trouble for all packages that mix C++ and Fortran
code, like R does.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70515
base-commit: c47fc5727af5078e0600f17434a4073ec4b0afab
