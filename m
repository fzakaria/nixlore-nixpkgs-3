From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] sing-box: 1.14.12 -> 1.14.13
Date: Fri, 01 Jan 2027 22:27:15 +0000
Message-ID: <610118.c8292452898@nixpkgs.nixlore.dev>
In-Reply-To: <610118@nixpkgs.nixlore.dev>
References: <610118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610118#issuecomment-8292452898
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`13a455c`](https://github.com/Defelo/nixpkgs-review-gha/commit/13a455c5d5b9f4dca3a5365f74a49aebaf5c7e49))

Command: `nixpkgs-review pr 610118`
Commit: [`d714ecc8ba6d532c75779ef4f022c3c835463df5`](https://github.com/NixOS/nixpkgs/commit/d714ecc8ba6d532c75779ef4f022c3c835463df5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d714ecc8ba6d532c75779ef4f022c3c835463df5..pull/610118/head))
Merge: [`b468f79f74a3fd1dd6992f49c4bc6f1cef4a5e8e`](https://github.com/NixOS/nixpkgs/commit/b468f79f74a3fd1dd6992f49c4bc6f1cef4a5e8e)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/53208176771/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/a48kkyhj8haardnq2lyz35pym88vfa6r-sing-box-1.14.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/270plnjdbwc4812msq232c3kh7af9wrn-sing-box-1.14.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/616krikwwsfb4b0rvahzh29yfaqc8wmv-sing-box-1.14.13
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sing-box
