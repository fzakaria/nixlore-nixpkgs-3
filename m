From: "WowYouCanReallyDance" <WowYouCanReallyDance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jump-rs: init at 0.1.7
Date: Sat, 02 Jan 2027 12:38:17 +0000
Message-ID: <610532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610532
X-GitHub-Login: WowYouCanReallyDance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102123817.hRI83PNDt9XzOTIC2gRK76Mafz6KWlm2HwuX1o-IY9o@z>

Adds `jump-rs` 0.1.7, a Rust CLI that jumps to directories using mnemonic tags.

- Built with `rustPlatform.buildRustPackage`; `src` and `cargoHash` are computed from the v0.1.7 GitHub archive / `Cargo.lock`.
- Uses `versionCheckHook` and `nix-update-script`.
- Adds the maintainer entry for `WowYouCanReallyDance` in a separate commit.

Note: I could not run `nix-build` locally (no Nix installation available in this environment); relying on ofborg / nixpkgs-review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610532
base-commit: 169e499513f132f114f2708a08be047ce40595a1
