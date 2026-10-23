From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nct6687d: 0-unstable-2026-08-15 -> 0-unstable-2026-12-22
Date: Fri, 23 Oct 2026 01:10:50 +0000
Message-ID: <560699.c6354958212@nixpkgs.nixlore.dev>
In-Reply-To: <560699@nixpkgs.nixlore.dev>
References: <560699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560699#issuecomment-6354958212
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023011050.tlsOZ1ziSg3LkefvHmthhVw76Kj3NIS8cyGs-J1gNkE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560699`
Commit: [`10cd429767df19d4e1740371cab319213bf5dcfa`](https://github.com/NixOS/nixpkgs/commit/10cd429767df19d4e1740371cab319213bf5dcfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10cd429767df19d4e1740371cab319213bf5dcfa..pull/560699/head))
Merge: [`9ab08cb9c07405dd857fa4fcbbc41787d09cfadc`](https://github.com/NixOS/nixpkgs/commit/9ab08cb9c07405dd857fa4fcbbc41787d09cfadc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39882142728/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yfcmn24bn82l4r4vl6p4c4mp417rlav6-nct6687d-0-unstable-2026-10-18 \
  /nix/store/as65wky2i75dj8mzn07n5svqwjsskyly-nct6687d-0-unstable-2026-10-18 \
  /nix/store/9yvl37rbx74v3nd5yhsaakfycspk014j-nct6687d-0-unstable-2026-10-18 \
  /nix/store/bqfhy9p4kqsqkhfgg6g74ym9nmmrh5g7-nct6687d-0-unstable-2026-10-18 \
  /nix/store/g84bm3dy5v11ma96nps1z7xszad39kwi-nct6687d-0-unstable-2026-10-18 \
  /nix/store/cg3mqa4jbms21kj13n3sq4sp55szi6fp-nct6687d-0-unstable-2026-10-18 \
  /nix/store/h43wwyn3z1f6vz1qj5lwdwjy9zx9zmam-nct6687d-0-unstable-2026-10-18 \
  /nix/store/ypr9v2c8d8vh197r5z3w57khsx2syjvq-nct6687d-0-unstable-2026-10-18 \
  /nix/store/ky9pyx6rpsxdaflxi5yx578znpzg8jv6-nct6687d-0-unstable-2026-10-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvnh50ndmxhi5q4ngv20l9hlxgk06j5x-nct6687d-0-unstable-2026-10-18 \
  /nix/store/mrrg5nijk9z308m2vnsk7pzdgk1ifgq1-nct6687d-0-unstable-2026-10-18 \
  /nix/store/7dkgsdpfpwz8cd5426ndq0b7lggcv2hw-nct6687d-0-unstable-2026-10-18 \
  /nix/store/75302kwwfmqpb4wbwjj16hyjwav9yska-nct6687d-0-unstable-2026-10-18 \
  /nix/store/8riaswzzqqjf1x8lrvghg3d2wvv6y7xp-nct6687d-0-unstable-2026-10-18 \
  /nix/store/rbwvh51pz1yynmz8myrj4xc6prdwlwv0-nct6687d-0-unstable-2026-10-18
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_6_12.nct6687d
- linuxKernel.packages.linux_6_1.nct6687d
- linuxPackages.nct6687d (linuxKernel.packages.linux_6_18.nct6687d)
- linuxKernel.packages.linux_7_2.nct6687d
- linuxPackages_xanmod.nct6687d (linuxKernel.packages.linux_xanmod.nct6687d)
- linuxKernel.packages.linux_6_6.nct6687d
- linuxPackages_xanmod_stable.nct6687d (linuxKernel.packages.linux_xanmod_latest.nct6687d, linuxPackages_xanmod_latest.nct6687d)
- linuxPackages_zen.nct6687d (linuxKernel.packages.linux_zen.nct6687d)
- linuxPackages_latest.nct6687d

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- linuxPackages.nct6687d (linuxKernel.packages.linux_6_18.nct6687d)
- linuxKernel.packages.linux_6_1.nct6687d
- linuxKernel.packages.linux_6_12.nct6687d
- linuxKernel.packages.linux_6_6.nct6687d
- linuxKernel.packages.linux_7_2.nct6687d
- linuxPackages_latest.nct6687d

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
