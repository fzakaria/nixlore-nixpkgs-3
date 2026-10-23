From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcvideocacher: 2026.5.2 -> 2026.12.13
Date: Fri, 23 Oct 2026 19:10:19 +0000
Message-ID: <542092.c6372710008@nixpkgs.nixlore.dev>
In-Reply-To: <542092@nixpkgs.nixlore.dev>
References: <542092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542092#issuecomment-6372710008
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023191019.g3fPuGB4lSGA0wpg-_iZ7uV65FMabbLuVmWa83wrDh4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 542092`
Commit: [`6b676ed5b54d5fc3849a7f0a0588e873e06df32b`](https://github.com/NixOS/nixpkgs/commit/6b676ed5b54d5fc3849a7f0a0588e873e06df32b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b676ed5b54d5fc3849a7f0a0588e873e06df32b..pull/542092/head))
Merge: [`7ec195b103801f966fa55fe0c825ac12e0f32501`](https://github.com/NixOS/nixpkgs/commit/7ec195b103801f966fa55fe0c825ac12e0f32501)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40007365628/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a60hgm4pjqgsq741bsll6krysfiwvh4x-vrcvideocacher-2026.9.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vrcvideocacher

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
