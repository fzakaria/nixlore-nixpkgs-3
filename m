From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] coolercontrol: 5.1.2 -> 5.2.1, modernize, move to `pkgs/by-name`
Date: Sun, 20 Dec 2026 17:05:49 +0000
Message-ID: <604733.c7890873718@nixpkgs.nixlore.dev>
In-Reply-To: <604733@nixpkgs.nixlore.dev>
References: <604733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604733#issuecomment-7890873718
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604733`
Commit: [`e237f590c1fea2fd7d719be4d785fed8b410fc49`](https://github.com/NixOS/nixpkgs/commit/e237f590c1fea2fd7d719be4d785fed8b410fc49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e237f590c1fea2fd7d719be4d785fed8b410fc49..pull/604733/head))
Merge: [`a6d7f884b7a2dd9c583b28a87307d53653decaa3`](https://github.com/NixOS/nixpkgs/commit/a6d7f884b7a2dd9c583b28a87307d53653decaa3)

Triggered by @keenanweaver (37268985)
Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/50652468420/attempts/1

---
### `x86_64-linux`
:fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- coolercontrol.coolercontrold
- coolercontrol.coolercontrol-gui
- coolercontrol.coolercontrol-ui-data
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- coolercontrol-gui
- coolercontrold

---
### `aarch64-linux`
:fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- coolercontrol.coolercontrol-ui-data
- coolercontrol.coolercontrol-gui
- coolercontrol.coolercontrold
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- coolercontrol-gui
- coolercontrold
