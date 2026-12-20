From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] proton-vpn-cli: 1.1.2 -> 1.2.0, proton-vpn: 4.20.0 -> 4.22.0, python3Packages.proton-vpn-api-core: 6.3.0 -> 7.0.0
Date: Sun, 20 Dec 2026 08:43:48 +0000
Message-ID: <604978.c7883581741@nixpkgs.nixlore.dev>
In-Reply-To: <604978@nixpkgs.nixlore.dev>
References: <604978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604978#issuecomment-7883581741
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604978`
Commit: [`da96a4c813ec73973a0c128520ce4307c41b10d0`](https://github.com/NixOS/nixpkgs/commit/da96a4c813ec73973a0c128520ce4307c41b10d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da96a4c813ec73973a0c128520ce4307c41b10d0..pull/604978/head))
Merge: [`c1975ae743be1f2f546230014a7bcfe2ae3db8ab`](https://github.com/NixOS/nixpkgs/commit/c1975ae743be1f2f546230014a7bcfe2ae3db8ab)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50601758759/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/i1d1dzh6nqxw7x0paydkwqbdg8f6i2pg-python3.13-proton-vpn-daemon-0.14.4 \
  /nix/store/8k8bldqvvgy09vdngywzs2p4bjy771d6-proton-vpn-4.22.0 \
  /nix/store/hjvj4hm3ssicld43d094d1wjbcic8h0d-python3.13-proton-vpn-daemon-0.14.4-dist \
  /nix/store/sza0bvxyq7a1ks9ss6gdd4i373zdz0qx-python3.14-proton-vpn-api-core-7.0.0-dist \
  /nix/store/frfznfpir441lxask57jimazyzwrpfh1-python3.13-proton-vpn-api-core-7.0.0-dist \
  /nix/store/b8aayja5w1x9wzw7i5r9cvk5lkk86a8h-python3.14-proton-vpn-api-core-7.0.0 \
  /nix/store/4blln9rmci3hlmczcwnnlkns0hry03x8-python3.14-proton-vpn-daemon-0.14.4 \
  /nix/store/4sxj1n4saliz4k1dj9qjaiv8vpwyqqhs-proton-vpn-4.22.0-dist \
  /nix/store/8q8mcr14r8g06v35a9i2dpq3qncpv4ly-python3.14-proton-vpn-daemon-0.14.4-dist \
  /nix/store/7y23h36858dwgigz20pdljxa8gw21gm4-proton-vpn-cli-1.2.0-dist \
  /nix/store/gwdbr046jd06rlz6p5wkkwrylr2170ms-proton-vpn-cli-1.2.0 \
  /nix/store/rgv50x1xvaa0hhxz9lmj5x41vx4fz4g3-python3.13-proton-vpn-api-core-7.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/k15zpbicqgzl49mis7gs716fd8fy6g40-python3.13-proton-vpn-daemon-0.14.4 \
  /nix/store/1l19cr775n9rz1421qqw04jm7z7f1yz6-python3.13-proton-vpn-daemon-0.14.4-dist \
  /nix/store/8imjnyh26j7wa920a0w0fqgvqp7b0arc-proton-vpn-cli-1.2.0 \
  /nix/store/wpg0f828lgm6q19d1qfrzzy8x5abjisa-python3.14-proton-vpn-api-core-7.0.0 \
  /nix/store/x73fah8bppk50lyl4zafckxs6qd5zvgh-proton-vpn-cli-1.2.0-dist \
  /nix/store/y6mns76dbm0n2s6yx14hwiplaj2vwnry-proton-vpn-4.22.0 \
  /nix/store/53ryrwn35z33fdhwa7arkry1rnsa59m3-python3.14-proton-vpn-daemon-0.14.4-dist \
  /nix/store/spfwhadpf4124z4m5v8pm6ck32i6d20r-python3.14-proton-vpn-daemon-0.14.4 \
  /nix/store/j18gwhhhi2c3r79ifc84lpc22sycrs7g-python3.13-proton-vpn-api-core-7.0.0-dist \
  /nix/store/7xcxa2h5xwdf0f8qp8dgi74q494ymlp3-python3.14-proton-vpn-api-core-7.0.0-dist \
  /nix/store/554i46ncxi3ibqd08z21ryvbaqgx6ib3-proton-vpn-4.22.0-dist \
  /nix/store/z2micm5gcd2pmv5rk71lqamqadx0ig2x-python3.13-proton-vpn-api-core-7.0.0
```
---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- proton-vpn-cli
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-api-core
- proton-vpn

---
### `aarch64-linux`
:white_check_mark: 6 packages built:

- python313Packages.proton-vpn-api-core
- proton-vpn-cli
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon
- proton-vpn

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
