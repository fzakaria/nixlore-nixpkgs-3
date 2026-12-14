From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Mon, 14 Dec 2026 05:16:29 +0000
Message-ID: <594460.c7688426606@nixpkgs.nixlore.dev>
In-Reply-To: <594460@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#issuecomment-7688426606
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 594460`
Commit: [`2605b8659f2c5181b768592b60f7721032f5a204`](https://github.com/NixOS/nixpkgs/commit/2605b8659f2c5181b768592b60f7721032f5a204) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2605b8659f2c5181b768592b60f7721032f5a204..pull/594460/head))
Merge: [`10df1a2668ad4e0aa2ac5b35e90048c47d7728a2`](https://github.com/NixOS/nixpkgs/commit/10df1a2668ad4e0aa2ac5b35e90048c47d7728a2)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/49208594567/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/8mjhii31hzswmsgz43v9d486njwpivza-python3.13-sherpa-onnx-2.0.4 \
  /nix/store/30ndj6llzi47r74pr75p2w4bfyb98fbw-nixpkgs-manual-27.05 \
  /nix/store/birq15x0iwsxm52l047fzw7aw0vccrv0-python3.14-sherpa-onnx-2.0.4 \
  /nix/store/w6k1aiyc5n0l4wyh2ak7ma5ipj7qnr5h-sherpa-onnx-2.0.4-python \
  /nix/store/i1ghadsgivkxzsyb7g05377kkix9jj0k-frigate-0.18.4 \
  /nix/store/hiw8zz5f55jq6ppz27q921qzxq469bgy-sherpa-onnx-2.0.4 \
  /nix/store/ys5rlddp73n881ma02pfy0cd0v0w3sgx-sherpa-onnx-2.0.4-debug \
  /nix/store/1cbk1xizh3f2wic8m0ffy66c2js8xcm6-fcitx5-vinput-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/pyna4czxxinyqng2hz27yhwjhdbc933w-nixpkgs-manual-27.05 \
  /nix/store/q62nx9as722d5vgpnm8lgkk5i54c4lki-sherpa-onnx-2.0.4-debug \
  /nix/store/8iaxd5g3r2pznl748idj86k7i10ipdy8-sherpa-onnx-2.0.4-python \
  /nix/store/bc73faj60pnq04kjq69wiz48chp1bx77-frigate-0.18.4 \
  /nix/store/9c4h2ba8276fs9dcmnlm4br3qcczyc4s-sherpa-onnx-2.0.4 \
  /nix/store/wikmkw2wd6z36j61x2gb1jy0xn7g11gx-fcitx5-vinput-2.5.0 \
  /nix/store/xz9dw679asr5mrwzsbgjawnbf460qcz2-python3.14-sherpa-onnx-2.0.4 \
  /nix/store/q00p80vsj9vrifmvrd86h9ccs80gfsv5-python3.13-sherpa-onnx-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/z4wd5lp7h0cxgci4ndgql8phkqfzdijq-python3.14-sherpa-onnx-2.0.4 \
  /nix/store/qr9jxyp28xdnb9l2vp784iq0wwgbksyf-sherpa-onnx-2.0.4-python \
  /nix/store/6qaml5pr7zvh7c2m8wm6x1v8r5gkvcaj-nixpkgs-manual-27.05 \
  /nix/store/dc76nnni0r7gwd0yhsh19b6bc042wcz3-sherpa-onnx-2.0.4 \
  /nix/store/b5kg7x2pnkqvplgkbjj7il8m3dmxfbh6-python3.13-sherpa-onnx-2.0.4
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- nixpkgs-manual
- fcitx5-vinput
- python314Packages.sherpa-onnx
- sherpa-onnx
- python313Packages.sherpa-onnx
- frigate

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
- fcitx5-vinput
- frigate

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
