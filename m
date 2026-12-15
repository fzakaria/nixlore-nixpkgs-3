From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ai-usagebar, gnomeExtensions.ai-usagebar: init at 1.59.0
Date: Tue, 15 Dec 2026 19:41:08 +0000
Message-ID: <602920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602920
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `ai-usagebar` and `gnomeExtensions.ai-usagebar` at 1.59.0.

[AI Usage Bar](https://github.com/akitaonrails/ai-usagebar) tracks AI plan usage through a CLI, TUI, Waybar integration, and GNOME Shell extension.

The CLI packaging is adapted from [upstream’s Nix package](https://github.com/akitaonrails/ai-usagebar/blob/v1.59.0/nix/package.nix).


## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux — evaluated, not built
- Tested:
  - [x] Upstream Rust tests: 3,384 passed; 22 ignored
  - [x] All six GNOME JavaScript test files
  - [x] CLI/TUI help and vendor-catalog smoke test
  - [x] CLI version check and installed GSettings schema validation
  - [x] nixfmt, statix, deadnix, and nixpkgs-vet

The packaging was developed with assistance from OpenCode (GPT-6.1 Sol),
disclosed in the commit trailers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602920
base-commit: 49c49a4794fdbd6ddf74c10e43ba0c822e81dc04
