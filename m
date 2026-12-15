From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.11] grub2: add patch for CVE-2026-92728
Date: Tue, 15 Dec 2026 10:06:55 +0000
Message-ID: <602274.c7731109406@nixpkgs.nixlore.dev>
In-Reply-To: <602274@nixpkgs.nixlore.dev>
References: <602274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602274#issuecomment-7731109406
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 602274`
Commit: [`bc857f40759cfd813db1a6e3f21972ca45fa06f7`](https://github.com/NixOS/nixpkgs/commit/bc857f40759cfd813db1a6e3f21972ca45fa06f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc857f40759cfd813db1a6e3f21972ca45fa06f7..pull/602274/head))
Merge: [`9c82a1a03dbd4e81edbb2658a7c489d5023e442d`](https://github.com/NixOS/nixpkgs/commit/9c82a1a03dbd4e81edbb2658a7c489d5023e442d)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/49493245214/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 17 packages built:

- grub2 (grub2_light)
- grub2_efi
- grub2_ieee1275
- grub2_pvgrub_image
- grub2_pvhgrub_image
- grub2_xen
- grub2_xen_pvh
- calamares
- os-prober
- calamares-nixos
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network
- woeusb
- timeshift
- tests.trivial-builders.references
- woeusb-ng

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- grub2 (grub2_light)
- grub2_efi
- calamares
- os-prober
- calamares-nixos
- timeshift
- woeusb-ng

  :grey_question: 5 packages not supported on this runner:

- nixosTests.simple-vm
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.references

---
### `aarch64-darwin` (sandbox = false)

  :grey_question: 2 packages not supported on this runner:

- darwin.linux-builder
- darwin.linux-builder-x86_64
