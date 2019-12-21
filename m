From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Systemd v243.4
Date: Sat, 21 Dec 2019 14:39:11 +0000
Message-ID: <76134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76134
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #74207

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- [x] Built on NixOS
- [x] Tested via `nixos/tests/timezone.nix`

cc @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76134
base-commit: a96918dc15bc0ba095922ce52c8f4c1b89602901
