From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb3: 3.5.2 -> 3.5.4
Date: Tue, 20 Oct 2026 16:57:06 +0000
Message-ID: <572477.c6296380678@nixpkgs.nixlore.dev>
In-Reply-To: <572477@nixpkgs.nixlore.dev>
References: <572477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572477#issuecomment-6296380678
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020165706.FHW280zWhA15VxrG4UfsNhaBHz5HvkMns4Ce7Or4hMs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572477`
Commit: [`195f555f5f35b706f783365592a486167999bd3e`](https://github.com/NixOS/nixpkgs/commit/195f555f5f35b706f783365592a486167999bd3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/195f555f5f35b706f783365592a486167999bd3e..pull/572477/head))
Merge: [`dc9ce47a2e94e96579d2979513e4b3c1960859ad`](https://github.com/NixOS/nixpkgs/commit/dc9ce47a2e94e96579d2979513e4b3c1960859ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39459638405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/16gcf72zvdpyx9yqjyxc8h4sr461zh3d-couchdb-3.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkh1qlsrsyjmf135baq0k8ikq6m3h55w-couchdb-3.5.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2mii8719gzkskd417kpv18x5a839kc8k-couchdb-3.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- couchdb3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- couchdb3

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- couchdb3
