From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.32.0 -> 1.33.0
Date: Wed, 16 Dec 2026 20:33:02 +0000
Message-ID: <603323.c7784869391@nixpkgs.nixlore.dev>
In-Reply-To: <603323@nixpkgs.nixlore.dev>
References: <603323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603323#issuecomment-7784869391
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 603323`
Commit: [`3114a70df8c3f777150023e4836fb102c29f147e`](https://github.com/NixOS/nixpkgs/commit/3114a70df8c3f777150023e4836fb102c29f147e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3114a70df8c3f777150023e4836fb102c29f147e..pull/603323/head))
Merge: [`d32696814247634baa8e7293bdfdbf01be9b59d0`](https://github.com/NixOS/nixpkgs/commit/d32696814247634baa8e7293bdfdbf01be9b59d0)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/49876660813/attempts/1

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
:x: 1 package failed to build:

- zed-editor
