From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Mon, 26 Oct 2026 08:09:55 +0000
Message-ID: <576743.c6411250523@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#issuecomment-6411250523
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026080955.k2iBePbo6bSadBiKBz2F8cR5MBA375mX4dT4ywe-FxA@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576743`
Commit: [`28f68050aeb19a07aa5489aefeaa1799b4ee2f61`](https://github.com/NixOS/nixpkgs/commit/28f68050aeb19a07aa5489aefeaa1799b4ee2f61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28f68050aeb19a07aa5489aefeaa1799b4ee2f61..pull/576743/head))
Merge: [`14304af5e55d0aca9e2bf757e34251f31f226012`](https://github.com/NixOS/nixpkgs/commit/14304af5e55d0aca9e2bf757e34251f31f226012)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/40288199809/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/2j23hzwbc109yn583fh74p84ymq2c8vb-mitos-0.1.2 \
  /nix/store/gc52d0hk3l9jf3lbjpyh29h8aihkmp3l-mitos-unwrapped-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/hayi1fnmmqx2px71bmb1891x3fx29cda-mitos-unwrapped-0.1.2 \
  /nix/store/hwiziczcdz37lwgwvlh78786491wjzi9-mitos-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mitos-unwrapped
- mitos

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mitos-unwrapped
- mitos

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mitos
- mitos-unwrapped
