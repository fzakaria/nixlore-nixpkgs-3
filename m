From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaugePlugins.html-report: 4.3.2 -> 4.5.0
Date: Sat, 21 Nov 2026 21:52:27 +0000
Message-ID: <591424.c7069779943@nixpkgs.nixlore.dev>
In-Reply-To: <591424@nixpkgs.nixlore.dev>
References: <591424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591424#issuecomment-7069779943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121215227.fVgYZtlX043ozZ807t32UO0EWG9RjUsbtDpCI1_FgQk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591424`
Commit: [`a607fbf015e111e34fe6486e397f10f1a0c53221`](https://github.com/NixOS/nixpkgs/commit/a607fbf015e111e34fe6486e397f10f1a0c53221) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a607fbf015e111e34fe6486e397f10f1a0c53221..pull/591424/head))
Merge: [`161558c19658512cea14256ccc2376ff4350ee7e`](https://github.com/NixOS/nixpkgs/commit/161558c19658512cea14256ccc2376ff4350ee7e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953348353/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ldlaplaa7r67f8vki63l1p2xi3v3i50r-gauge-plugin-html-report-4.4.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5cgp0q08nbp9yqcdgl495bbisilr3hfn-gauge-plugin-html-report-4.4.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d5w7xqip6piiw3xpxr7ykdmk2lks8ihs-gauge-plugin-html-report-4.4.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.html-report

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.html-report

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gaugePlugins.html-report
