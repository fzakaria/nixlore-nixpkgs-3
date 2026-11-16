From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 4.12.0 -> 4.13.1
Date: Mon, 16 Nov 2026 21:08:22 +0000
Message-ID: <589147.c6929392136@nixpkgs.nixlore.dev>
In-Reply-To: <589147@nixpkgs.nixlore.dev>
References: <589147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589147#issuecomment-6929392136
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116210822.Y30FoKoDPrk6VSCPKMz6M4f-OWpx8TP270piU8RTBIw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589147`
Commit: [`6f8e55feb6f960a3911c95c436d00b0b4368ca3d`](https://github.com/NixOS/nixpkgs/commit/6f8e55feb6f960a3911c95c436d00b0b4368ca3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f8e55feb6f960a3911c95c436d00b0b4368ca3d..pull/589147/head))
Merge: [`e819f7a52fc70aa389c34a5d7e69fce727a5b68f`](https://github.com/NixOS/nixpkgs/commit/e819f7a52fc70aa389c34a5d7e69fce727a5b68f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43955160251/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkx7gl82hw85xhni3dmyrc4yajrw5ybl-syslog-ng-4.13.0 \
  /nix/store/fc1zdcxmm4xipyjw4wx66jy0yg803wp3-syslog-ng-4.13.0-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sgcx2p1ajidhqplm2sa9yxx0lqzikry3-syslog-ng-4.13.0-man \
  /nix/store/q5vk2mqzq5r7k0xhwmx9g9y4792jbni0-syslog-ng-4.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- syslogng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- syslogng
