From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livekit-protocol: 1.1.17 -> 2.1.0
Date: Wed, 04 Nov 2026 08:49:02 +0000
Message-ID: <538677.c6626652477@nixpkgs.nixlore.dev>
In-Reply-To: <538677@nixpkgs.nixlore.dev>
References: <538677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538677#issuecomment-6626652477
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104084902.OkqJGVx3D8eNPB6SjbQPPEkenHfdSL8QHOgVVNbIgGc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 538677`
Commit: [`937519b4527dd35ebf38d9213f1c516970e8a853`](https://github.com/NixOS/nixpkgs/commit/937519b4527dd35ebf38d9213f1c516970e8a853) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/937519b4527dd35ebf38d9213f1c516970e8a853..pull/538677/head))
Merge: [`3e2ac96df8bef2e2b98812de5bfe574383382423`](https://github.com/NixOS/nixpkgs/commit/3e2ac96df8bef2e2b98812de5bfe574383382423)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41801876679/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3w53n9z6n857sf1v12sqfi3h5c06b35c-python3.14-livekit-protocol-1.1.29 \
  /nix/store/0n7rzfky0amc8mxd1ma1cqjxlk4smmvq-lasuite-meet-1.36.3-dist \
  /nix/store/gx7wazxwr3qgvp70ga7ms3j7vfrzbkc7-python3.14-livekit-api-1.1.0 \
  /nix/store/d8qhmw39jkx979b9q50yxpfbvy7h7jh4-python3.13-livekit-api-1.1.0-dist \
  /nix/store/vmh005cnlln0jmcmr0x7pwd3qr96m444-python3.13-livekit-api-1.1.0 \
  /nix/store/w8sr38xk95yxfgsg7bhq3l0csr4m7j2c-python3.14-livekit-protocol-1.1.29-dist \
  /nix/store/i247d8xfbbvzprq1w7684ipwg3v36rr7-python3.14-livekit-api-1.1.0-dist \
  /nix/store/dnhadbs377w5fvdsmr8p7phh7dfd0hp2-python3.13-livekit-protocol-1.1.29 \
  /nix/store/vcdrakzjcqmra40vglf9iarnp6y37jx4-python3.13-livekit-protocol-1.1.29-dist \
  /nix/store/7ppwgvhj3qz865inv0gvh28mmdnr4wh4-lasuite-meet-1.36.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l1prki6lf8ip92ma648p4p8d0f3prm09-lasuite-meet-1.36.3-dist \
  /nix/store/ahilmpy7g33j3agigascqw09h0irfrnk-python3.14-livekit-api-1.1.0 \
  /nix/store/dzky290zkjfb1d7vfsxy80ik8m91rxbh-python3.13-livekit-protocol-1.1.29-dist \
  /nix/store/20ldmbsrzfddkjgccpcyywigqcgp5d84-python3.13-livekit-api-1.1.0 \
  /nix/store/qz372ka2g96c1m4ix4qixnlv02y199q7-lasuite-meet-1.36.3 \
  /nix/store/lnzjdmwzad2xis3dhyfv27g0fr9skvsa-python3.14-livekit-protocol-1.1.29-dist \
  /nix/store/s1mycb6rvkn2z3q70s80ai8ln0qv9bzc-python3.14-livekit-api-1.1.0-dist \
  /nix/store/x3cvd3ghgh3v9c8bc4hnvrvfykkdrp4r-python3.13-livekit-api-1.1.0-dist \
  /nix/store/fj9x86p915npmimbmjlgd1kw8jid0ghl-python3.14-livekit-protocol-1.1.29 \
  /nix/store/zbqfv16hpz7kxh5n5jwzznmkwxq9wslw-python3.13-livekit-protocol-1.1.29
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aw5kq0gashn94yw0midcs8wv4mnjxk6h-python3.14-livekit-api-1.1.0-dist \
  /nix/store/45dp8qm5kvmnk2hvsb754dlvyjlxcv73-python3.13-livekit-protocol-1.1.29-dist \
  /nix/store/r6fsjm4hg4bkd154awk0jz3w3mq02scl-python3.13-livekit-api-1.1.0-dist \
  /nix/store/rs6f09hrwyfjx4q92cy5zv15qlibfsvj-python3.14-livekit-protocol-1.1.29-dist \
  /nix/store/k1c3mlg711xam3fb3vpb6f744xsfn56y-python3.14-livekit-protocol-1.1.29 \
  /nix/store/5qi302834j8gza2blg1c60sq3sp62i17-python3.14-livekit-api-1.1.0 \
  /nix/store/08nsd3dzmz12s2gn80gs9fw40x586igd-python3.13-livekit-api-1.1.0 \
  /nix/store/w7wczzm486bnxlwbkvsbjh9y0h4r6rqr-python3.13-livekit-protocol-1.1.29
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.livekit-protocol
- python314Packages.livekit-api
- python314Packages.livekit-protocol
- python313Packages.livekit-api
- lasuite-meet

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.livekit-protocol
- python314Packages.livekit-api
- python314Packages.livekit-protocol
- python313Packages.livekit-api
- lasuite-meet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.livekit-api
- python313Packages.livekit-protocol
- python314Packages.livekit-api
- python314Packages.livekit-protocol
