From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Numpy: remove slow building and little used math library for more commonly used openblas
Date: Tue, 17 Feb 2015 04:07:11 +0000
Message-ID: <6381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6381
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was previously with ATLAS [Automatically Tuned Linear Algebra Software].
This takes ages and has little to no performance benefit over openblas+lapack.
And if you need this performance, you should really built it against your own hardware.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6381
base-commit: a52343ffe11c1b79130dee4626a2d84bc2d28aeb
