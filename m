From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.linode-metadata: 0.3.5 -> 0.5.0
Date: Wed, 21 Oct 2026 22:56:00 +0000
Message-ID: <567596.c6328389460@nixpkgs.nixlore.dev>
In-Reply-To: <567596@nixpkgs.nixlore.dev>
References: <567596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567596#issuecomment-6328389460
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021225600._g-aSmBnOdyNIZmdhXRhnG-JxqlhUP_XdiabZpNeLoI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567596`
Commit: [`8c18574308feefb7ccfc7cc089e83bb762d1d832`](https://github.com/NixOS/nixpkgs/commit/8c18574308feefb7ccfc7cc089e83bb762d1d832) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c18574308feefb7ccfc7cc089e83bb762d1d832..pull/567596/head))
Merge: [`b3497d3c79fe0eab7ce68ed1a77b40843e332429`](https://github.com/NixOS/nixpkgs/commit/b3497d3c79fe0eab7ce68ed1a77b40843e332429)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39689478825/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yag2bgankwh88623x2c75wkslmavxsyc-python3.13-linode-metadata-0.4.0-dist \
  /nix/store/93w2bw4yyzxymiz063g16v6nx2kfhhp1-linode-cli-5.56.2 \
  /nix/store/rrjvwp5pbks5pnrgz00ni18digsqlqad-python3.14-linode-metadata-0.4.0 \
  /nix/store/fzqwg49s1idy5y6a39mmfa5i46grbf67-python3.14-linode-metadata-0.4.0-dist \
  /nix/store/0kkimvmx5a08a9rn9sbhqsdx1560f4xd-python3.13-linode-metadata-0.4.0 \
  /nix/store/1nd0525xh1b62q2sgssxpjif0vwxy30a-linode-cli-5.56.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9d3fpxg100ljsi7jv5cmyfhrjj6jaqj-linode-cli-5.56.2-dist \
  /nix/store/vih05vpp1aclx3sd4xv5w8rl9jpll9ms-python3.13-linode-metadata-0.4.0 \
  /nix/store/53m65dl927zhd7jscncgnb98y473qml6-python3.14-linode-metadata-0.4.0 \
  /nix/store/mabascdxwccyrjmd35r1xk29949yavyz-linode-cli-5.56.2 \
  /nix/store/k9d64nx8ha2jx3kwbwayhlxmlqg6y58j-python3.14-linode-metadata-0.4.0-dist \
  /nix/store/5xa267k6wsq9d9md454k76vabr8hfihr-python3.13-linode-metadata-0.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kq6qqmihkip9bdy43qzdzgfzq16y9dgh-python3.13-linode-metadata-0.4.0-dist \
  /nix/store/flq68fz2f7c3ii9za9alwlrsc5px0ji9-linode-cli-5.56.2 \
  /nix/store/bny8j7py89qx59wjjhz4qkfh7rmwwxhr-python3.14-linode-metadata-0.4.0 \
  /nix/store/k2bmk6x7x4pjg94ryp1v0jcj1zyzz465-python3.13-linode-metadata-0.4.0 \
  /nix/store/ccqxbjj1mf10izimsdq8vsscgvca7bnf-python3.14-linode-metadata-0.4.0-dist \
  /nix/store/mkniyknbr2m0xv45gs3m9n99gvgxc0x0-linode-cli-5.56.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.linode-metadata
- python314Packages.linode-metadata
- linode-cli

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.linode-metadata
- python314Packages.linode-metadata
- linode-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- linode-cli
- python313Packages.linode-metadata
- python314Packages.linode-metadata
