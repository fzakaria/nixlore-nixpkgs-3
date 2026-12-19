From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] coolercontrol: 5.1.2 -> 5.2.0, modernize, move to `pkgs/by-name`
Date: Sat, 19 Dec 2026 17:37:35 +0000
Message-ID: <604733.c7871627403@nixpkgs.nixlore.dev>
In-Reply-To: <604733@nixpkgs.nixlore.dev>
References: <604733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604733#issuecomment-7871627403
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219173735.eoVGOLAckGMkSl4pRboCdc-KMwzP2qb3qhJ1T5uP0HI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604733`
Commit: [`f2eb79cc442e965d918e29e821d76cb74be72524`](https://github.com/NixOS/nixpkgs/commit/f2eb79cc442e965d918e29e821d76cb74be72524) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2eb79cc442e965d918e29e821d76cb74be72524..pull/604733/head))
Merge: [`6ce83b94301d0e71d4485582282bb5f87f38cf40`](https://github.com/NixOS/nixpkgs/commit/6ce83b94301d0e71d4485582282bb5f87f38cf40)

Triggered by @keenanweaver (37268985)
Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/50516098519/attempts/1

---
### `x86_64-linux`
:fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- coolercontrol.coolercontrol-gui
- coolercontrol.coolercontrold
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
- coolercontrol.coolercontrold
- coolercontrol.coolercontrol-gui
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- coolercontrol-gui
- coolercontrold
