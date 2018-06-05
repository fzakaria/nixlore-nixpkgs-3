From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lib: bitAnd, bitOr, bitXor"
Date: Tue, 05 Jun 2018 16:44:35 +0000
Message-ID: <41490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41490
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#41373

The literal 64 bit integer `9223372036854775807` breaks 32 bit nix installations (the integer doesn’t parse there).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41490
base-commit: 6842319f8148cfb9d1644ebc0465169d75d91317
