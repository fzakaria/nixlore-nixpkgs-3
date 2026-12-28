From: "sebsgent" <sebsgent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nbxplorer: 2.6.25 -> 2.6.27
Date: Mon, 28 Dec 2026 13:34:41 +0000
Message-ID: <608488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608488
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changes: https://github.com/btcpayserver/NBXplorer/compare/v2.6.25...v2.6.27
- https://github.com/btcpayserver/NBXplorer/pull/592
- https://github.com/MetacoSA/NBitcoin/pull/1401
- Supersedes: https://github.com/NixOS/nixpkgs/pull/601169

> When NBXplorer builds a PSBT at a requested fee rate, a fractional fee now rounds up to the next whole satoshi. This prevents rounding from putting the transaction below the requested rate.

`update.sh` (aborted, exit 1):

```
Verifying commit
gpg: Signature made Wed 16 Dec 2026 04:51:53 AM CET
gpg:                using RSA key B5690EEEBB952194
gpg: Can't check signature: No public key
```

| Release | Tag signature | Commit signature |
|---|---|---|
| v2.6.25 | none | `6618763EF09186FE` (Nicolas Dorier) |
| v2.6.26 | none | `6618763EF09186FE` (Nicolas Dorier) |
| v2.6.27 | none | `B5690EEEBB952194` (GitHub web-flow) |

CC: @prusnak @seberm

Assisted-by: Claude Code (Claude Opus 5.6)

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608488
base-commit: 2a3bc6059cce03a1dfc4e30c7d30df0847238486
