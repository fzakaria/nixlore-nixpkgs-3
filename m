From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] swaywardgreet: init at 26.10.0-beta.2
Date: Tue, 29 Dec 2026 12:58:02 +0000
Message-ID: <608922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608922
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229125802.mZY1NQVTED1nE0f6OjAtvzQIGWxl1ZvhqwlAQbVDpNo@z>

Add `swaywardgreet`, a Wayland `greetd` greeter from the `swayward-wm` family.

- Upstream: https://github.com/swayward-wm/swaywardgreet
- Uses `rustPlatform.buildRustPackage`, `__structuredAttrs = true`, `strictDeps = true`, `versionCheckHook`, and `nix-update-script`.
- Installs shell completions, man page, `libexec/swaywardgreet-session`, and validates example KDL configs during `postInstall`.
- Tested locally with `nix-build -A swaywardgreet` (Linux `x86_64-linux`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608922
base-commit: 22e101932eec5491a12524f36d599375941c9fd1
