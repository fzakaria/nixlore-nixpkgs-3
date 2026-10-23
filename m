From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: 2.2.7.5 -> 2.5.18
Date: Fri, 23 Oct 2026 10:22:02 +0000
Message-ID: <553491.c6362730754@nixpkgs.nixlore.dev>
In-Reply-To: <553491@nixpkgs.nixlore.dev>
References: <553491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553491#issuecomment-6362730754
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023102202.DazkEdXZLdrZiJ7779aJTMKVHeJzSr6E0BPFbFSNJHA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553491`
Commit: [`b4b5959d9bdb0bdfd144810667298f8f3f62cdfe`](https://github.com/NixOS/nixpkgs/commit/b4b5959d9bdb0bdfd144810667298f8f3f62cdfe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4b5959d9bdb0bdfd144810667298f8f3f62cdfe..pull/553491/head))
Merge: [`ab44f5b4b4837ba79bc12f9111936762a3cb9c92`](https://github.com/NixOS/nixpkgs/commit/ab44f5b4b4837ba79bc12f9111936762a3cb9c92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39937775651/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/55bcqh753k7q5fpxcg4snbjbd35cvsbx-v2raya-2.5.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kvvzw4dysbvan4qwdssfnxwk04nwvaji-v2raya-2.5.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- v2raya

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- v2raya

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
