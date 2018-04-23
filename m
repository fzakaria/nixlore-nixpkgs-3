From: "srl295" <srl295@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: icu: 60.x -> 61.1
Date: Mon, 23 Apr 2018 21:30:15 +0000
Message-ID: <39388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39388
X-GitHub-Login: srl295
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

need icu 61.1 per https://github.com/NixOS/nixpkgs/pull/35294 discussion

### Steps to reproduce

nix-env -i icu61

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

Not able to paste that here, but it says nix-env (Nix) 2.0, 18.03.132021.c0c5571ec1a (Impala)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39388
