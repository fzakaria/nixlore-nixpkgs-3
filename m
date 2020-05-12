From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: os-prober: test uses import-from-derivation
Date: Tue, 12 May 2020 16:35:11 +0000
Message-ID: <87679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87679
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/87592#issuecomment-627391267; I'm not sure exactly what causes this one but https://github.com/NixOS/nixpkgs/blob/11f49fb94d39ea4548d019542b0d7739d7019789/nixos/tests/os-prober.nix#L37-L38 looks fishy.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87679
