From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tccplus: init at 0-unstable-2024-09-25
Date: Fri, 25 Dec 2026 14:40:32 +0000
Message-ID: <607241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607241
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages [tccplus](https://github.com/jslegendre/tccplus), a macOS command-line tool that uses private functions in `TCC.framework` to grant or reset Transparency, Consent, and Control permissions for an application bundle.

The binary is ad-hoc signed with the upstream `com.apple.private.tcc.manager` entitlement. Actually changing permission records requires SIP and AMFI to be disabled; the build and help output were checked on aarch64-darwin, but changing TCC records was not exercised.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

Assisted-by: DeepSeek V4.1 Flash 1214 Free (opencode)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607241
base-commit: fbf417ac3463da9dce9ac913fa8cc1ac06b6746f
