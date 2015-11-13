From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/64] Use per-derivation sandbox profiles
Date: Fri, 13 Nov 2015 03:11:17 +0000
Message-ID: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin @henrytill @jwiegley @datakurre and anybody else interested in Darwin stuff.

This solution is in my opinion more viable long-term than continually adding more permissions to the default nix sandbox.

See https://github.com/NixOS/nix/pull/695

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11001
base-commit: 815e9f5af288b3d44a7a926469b25cf58663fe40
