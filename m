From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] Cygwin hooks for stdenvNative and cygwin fixes for various packages
Date: Mon, 02 Feb 2015 15:04:10 +0000
Message-ID: <6101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6101
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Todo:
- [x] rebased onto current master
- [x] publish [technical report](http://ternaris.com/lab/nix-on-windows.html) detailing this work
- [x] Verify perl 5.20 builds with windows, it was perl 5.16 when we tested the last time.
- [x] proof-read rebased diff that non-cygwin stdenv is untouched
- [x] travis error(s) - I don't understand the current error

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6101
base-commit: f02284a36194619d4533b3349d4f67bc5cd54b19
