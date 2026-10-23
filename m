From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safeeyes: 3.6.1 -> 3.7.1
Date: Fri, 23 Oct 2026 00:57:14 +0000
Message-ID: <561119.c6354785384@nixpkgs.nixlore.dev>
In-Reply-To: <561119@nixpkgs.nixlore.dev>
References: <561119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561119#issuecomment-6354785384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023005714.Vhqx8WgQC2zcMIzajH84uuFGYPtAX7wEkbpFyuULxYw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561119`
Commit: [`daac2e462a98689a2f117c924997269b3c1cff2a`](https://github.com/NixOS/nixpkgs/commit/daac2e462a98689a2f117c924997269b3c1cff2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/daac2e462a98689a2f117c924997269b3c1cff2a..pull/561119/head))
Merge: [`5845a2aeec8a09f4a0e292919595ba25aa61f16f`](https://github.com/NixOS/nixpkgs/commit/5845a2aeec8a09f4a0e292919595ba25aa61f16f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39880621761/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynymss4q2bv8lynq3wxlwya67b6z7kvy-safeeyes-3.5.1 \
  /nix/store/q5xlbmhf4fwx43n9m07cnzkcahm6p1fc-safeeyes-3.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/czs4j3zd3b8hsbammj48i17w04bipx35-safeeyes-3.5.1-dist \
  /nix/store/fprznsj19pbahnbabcq0asa6i22b76id-safeeyes-3.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- safeeyes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- safeeyes

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
