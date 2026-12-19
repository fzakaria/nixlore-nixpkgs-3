From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dux-*: 2.2.0 -> 2.2.1
Date: Sat, 19 Dec 2026 10:16:58 +0000
Message-ID: <604588.c7865254588@nixpkgs.nixlore.dev>
In-Reply-To: <604588@nixpkgs.nixlore.dev>
References: <604588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604588#issuecomment-7865254588
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604588`
Commit: [`860f57cdc9f6c8c601404ce27c7ff0bec22b5c47`](https://github.com/NixOS/nixpkgs/commit/860f57cdc9f6c8c601404ce27c7ff0bec22b5c47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/860f57cdc9f6c8c601404ce27c7ff0bec22b5c47..pull/604588/head))
Merge: [`ee61753b359429dbc9268f9cd9be7c5047adcb58`](https://github.com/NixOS/nixpkgs/commit/ee61753b359429dbc9268f9cd9be7c5047adcb58)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50473276100/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/zhvlbw6jzrwhyyswcww706dxqp1586y4-dux-calendar-2.2.1 \
  /nix/store/5bb7m2qkkvrlkrm61v3q7kbaah117a30-dux-qt-runtime-0.4.88 \
  /nix/store/5ijxmzgplhqss3rxqd74wzahcqaa2vka-dux-qt-runtime-0.4.88-debug \
  /nix/store/l9rrxvma62i26hddnklddwkl8343k9g9-dux-files-2.2.1 \
  /nix/store/5zm50dvdqa2w0j1nwv8wrn3slybgw752-dux-search-2.2.1 \
  /nix/store/y2gg3jnlnc0p2ng0nv9jjxl519md8xl3-dux-greeter-2.2.1 \
  /nix/store/wrbmpc98n9kmihmsxd5y2kxnzjkgfqw7-dux-shell-2.2.1 \
  /nix/store/45f0q45imrd3hbwa5kjn09xcycqgqbhq-dux-gop-2.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/c6b765n9dbvjaqfcqmzk1fwkpl73584c-dux-greeter-2.2.1 \
  /nix/store/ca9q731kafn9hj2hiak57vjlvm6pn56i-dux-qt-runtime-0.4.88-debug \
  /nix/store/ssjsbl61mf6rizm5iczql6brn2g02f7i-dux-shell-2.2.1 \
  /nix/store/1sfq6lfggv5qyg2k4ii8k7hj05lwnhvw-dux-gop-2.2.1 \
  /nix/store/fadv7m2b6j798l9j8a6j8cngclsw3mci-dux-search-2.2.1 \
  /nix/store/6jk2hg3nq90grifxm8mr5iskxg0bir7q-dux-qt-runtime-0.4.88 \
  /nix/store/kyqz1chkq83m7w8wdif7kln90wir0fin-dux-files-2.2.1 \
  /nix/store/yadzz49i437s96ai3ki5yj7gy3i155km-dux-calendar-2.2.1
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- dux-gop
- dux-calendar
- dux-qt-runtime
- dux-search
- dux-greeter
- dux-shell
- dux-files

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- dux-gop
- dux-greeter
- dux-qt-runtime
- dux-calendar
- dux-search
- dux-shell
- dux-files
