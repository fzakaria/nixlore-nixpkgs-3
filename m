From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-functions: remove recurseIntoAttrs
Date: Thu, 15 Nov 2018 15:03:37 +0000
Message-ID: <50405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50405
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents from tooling like nix-review/nox-review from trying to build those.
Also we probably don't want to evaluate nixos when updating the nix search index.
Hopefully also fix https://github.com/NixOS/ofborg/issues/269

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50405
base-commit: b1c149d47ad74232da02ac35fe3fed5749be7483
