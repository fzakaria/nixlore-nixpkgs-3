From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu_scripts: 0-unstable-2026-10-23 -> 0-unstable-2026-12-31
Date: Sun, 29 Nov 2026 07:36:01 +0000
Message-ID: <594910.c7252572865@nixpkgs.nixlore.dev>
In-Reply-To: <594910@nixpkgs.nixlore.dev>
References: <594910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594910#issuecomment-7252572865
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129073601.Vk6rtW7DPR2J6IhYsQmc41YFh5uTQpbUlcA8VmZBU6k@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594910`
Commit: [`18054242bd430aa482467a0db7ff643c448599c2`](https://github.com/NixOS/nixpkgs/commit/18054242bd430aa482467a0db7ff643c448599c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18054242bd430aa482467a0db7ff643c448599c2..pull/594910/head))
Merge: [`f76cf16fee060e74321e8b8343b08ec0db7facbe`](https://github.com/NixOS/nixpkgs/commit/f76cf16fee060e74321e8b8343b08ec0db7facbe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238462064/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qgcyw48am5f8j579ps5x20qia7wlnn9-nu_scripts-0-unstable-2026-11-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6anmbq08gi7ga3g1cdrh4kq63px43qn-nu_scripts-0-unstable-2026-11-21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yfysq787i7i906qzy5smif29csswdgiv-nu_scripts-0-unstable-2026-11-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nu_scripts

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nu_scripts

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nu_scripts
