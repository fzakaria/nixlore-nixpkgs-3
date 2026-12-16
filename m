From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.32.0 -> 1.33.0
Date: Wed, 16 Dec 2026 23:32:36 +0000
Message-ID: <603323.c7789289350@nixpkgs.nixlore.dev>
In-Reply-To: <603323@nixpkgs.nixlore.dev>
References: <603323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603323#issuecomment-7789289350
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 603323`
Commit: [`1ccee82606ecc8bbb94597d99014ceb03dd7b0c7`](https://github.com/NixOS/nixpkgs/commit/1ccee82606ecc8bbb94597d99014ceb03dd7b0c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ccee82606ecc8bbb94597d99014ceb03dd7b0c7..pull/603323/head))
Merge: [`0be55a73303ea266f06bc7b33f145b0ea788622f`](https://github.com/NixOS/nixpkgs/commit/0be55a73303ea266f06bc7b33f145b0ea788622f)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/49901904851/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/033n949dppq3rd4qskja87d974m230ri-zeditor \
  /nix/store/zqi0il1f2jhl4jv0irbih7s10a66gzwk-zed-editor-1.33.0 \
  /nix/store/c20xrd4md161fbs0ay2kmdz1gz4gwc7y-zed-editor-1.33.0-remote_server
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/kn8q8zh4zl6b73wqn11zhi9hdirsdnsy-zeditor \
  /nix/store/z2p4i3009547wn1cz6r6yaaprpv6ghmv-zed-editor-1.33.0 \
  /nix/store/7ms75388sfgj551df8f8k6yw1ixn5jlx-zed-editor-1.33.0-remote_server
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/3wq7g4dym7gym1b80cb76y04x5m4ay2k-zed-editor-1.33.0 \
  /nix/store/4wvd2m0bq6g7rfh87wbfcjy2wdzz8w5k-zed-editor-1.33.0-remote_server
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- zed-editor
- zed-editor-fhs

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- zed-editor
- zed-editor-fhs

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zed-editor
