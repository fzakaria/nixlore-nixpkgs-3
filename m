From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backintime-common: 1.6.1 -> 1.7.1
Date: Tue, 20 Oct 2026 05:49:13 +0000
Message-ID: <574605.c6284360988@nixpkgs.nixlore.dev>
In-Reply-To: <574605@nixpkgs.nixlore.dev>
References: <574605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574605#issuecomment-6284360988
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020054913.DH9leQWhLjQulrOjgelKiZaUc4Ec16LkHkjE8glmjt4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574605`
Commit: [`060a895a65ad7451ae7e781214cb88fc6c54fa54`](https://github.com/NixOS/nixpkgs/commit/060a895a65ad7451ae7e781214cb88fc6c54fa54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/060a895a65ad7451ae7e781214cb88fc6c54fa54..pull/574605/head))
Merge: [`613e1e2e8a0fb23e85bb5656c4629faf391aaf2b`](https://github.com/NixOS/nixpkgs/commit/613e1e2e8a0fb23e85bb5656c4629faf391aaf2b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39376600663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/076x7ssizprkgns1yabv8fsqx7nr4yps-backintime-qt-1.6.2 \
  /nix/store/c6sfaqrqi99aylwsd1axdysvi3ifq5b8-backintime-common-1.6.2 \
  /nix/store/ljwzi9ca32zfm4lqqxbyw10f9cchgr33-backintime-common-1.6.2-doc \
  /nix/store/a6fln58mw83m5sck64f7ypks2cpdgm35-backintime-common-1.6.2-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bld5a1dnyhnvcdmpffzkm85jzgdq0vp7-backintime-common-1.6.2 \
  /nix/store/vcfsycjwf94s0n3ivad1h7syb8p2ldq1-backintime-qt-1.6.2 \
  /nix/store/q9sb5gb790x9b5nddm7jgpgvkxj9sibk-backintime-common-1.6.2-man \
  /nix/store/axg1kyw6175442k5bbqk0hd9z47kblbi-backintime-common-1.6.2-doc
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- backintime-common
- backintime (backintime-qt)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- backintime-common
- backintime (backintime-qt)

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
