From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "pari: 2.11.2 -> 2.11.3"
Date: Wed, 11 Mar 2020 10:40:01 +0000
Message-ID: <82311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82311
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#81950

Breaks sage, its main consumer: https://trac.sagemath.org/ticket/29313

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82311
base-commit: 5f77ff63849396c2b0dd243c0bb9fdae13c0fab6
