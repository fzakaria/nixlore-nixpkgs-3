From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swayward: init at 26.10.0-beta.5
Date: Tue, 29 Dec 2026 13:03:33 +0000
Message-ID: <608924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `swayward`, an i3/sway-compatible Wayland compositor built on Smithay (based on niri).

- Upstream: https://github.com/swayward-wm/swayward
- Uses `rustPlatform.buildRustPackage`, `__structuredAttrs = true`, `strictDeps = true`, `versionCheckHook`, and `nix-update-script`.
- Installs `swayward`, `swaywardmsg`, `swayward-sway-to-kdl`, shell completions, Wayland session desktop entry, portals config, and systemd user units.
- Tested locally with `nix-build -A swayward` (Linux `x86_64-linux`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608924
base-commit: bc7fff1bd7a92bc226f5ccf4e2297430d2124af7
