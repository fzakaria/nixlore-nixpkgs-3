From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlamp-server: 0.43.0 -> 0.47.0
Date: Fri, 23 Oct 2026 04:42:39 +0000
Message-ID: <557707.c6357558622@nixpkgs.nixlore.dev>
In-Reply-To: <557707@nixpkgs.nixlore.dev>
References: <557707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557707#issuecomment-6357558622
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023044239.JEM4gJy3OjdgbA0iXkGhdD13CLTDLBi0pogD4lM9Qag@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557707`
Commit: [`0f4e2ed282dd273d0c8536834f96b0946b3b7922`](https://github.com/NixOS/nixpkgs/commit/0f4e2ed282dd273d0c8536834f96b0946b3b7922) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f4e2ed282dd273d0c8536834f96b0946b3b7922..pull/557707/head))
Merge: [`bbfa4d9294df8572956fc33966db3ab01826be41`](https://github.com/NixOS/nixpkgs/commit/bbfa4d9294df8572956fc33966db3ab01826be41)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39901039013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0lx8l3ijsn6yq3bcnai87l6nsjh10ygz-headlamp-server-0.46.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9sh647c9wpibv3gbfrxw4svj74fdnc4-headlamp-server-0.46.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- headlamp-frontend
- headlamp

  :white_check_mark: 1 package built:

- headlamp-server

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- headlamp-frontend
- headlamp

  :white_check_mark: 1 package built:

- headlamp-server

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- headlamp
- headlamp-frontend
- headlamp-server
