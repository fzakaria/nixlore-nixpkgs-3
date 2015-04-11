From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireshark: change dependency heimdal -> openssl
Date: Sat, 11 Apr 2015 11:27:32 +0000
Message-ID: <7319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7319
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes wirehsark build, which has been broken since commit
942e179974ceae1d8 (heimdal: Correct the openssl dependency).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7319
base-commit: 31ecb8203187367328b335416a6edfda1f673b18
