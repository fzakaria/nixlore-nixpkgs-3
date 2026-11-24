From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janus-gateway: 1.4.3 -> 1.4.7
Date: Tue, 24 Nov 2026 20:32:56 +0000
Message-ID: <592558.c7143715332@nixpkgs.nixlore.dev>
In-Reply-To: <592558@nixpkgs.nixlore.dev>
References: <592558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592558#issuecomment-7143715332
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124203256.XKs89MH1D9clf4U3GZ1qfCqVBwIgMLE1ELAmZ_5zsec@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592558`
Commit: [`8cbde61abcb0a3aa255359fa0ba35ff883d64166`](https://github.com/NixOS/nixpkgs/commit/8cbde61abcb0a3aa255359fa0ba35ff883d64166) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cbde61abcb0a3aa255359fa0ba35ff883d64166..pull/592558/head))
Merge: [`d930efdcffbc996aeb49c6d52a4a6c12c44a085e`](https://github.com/NixOS/nixpkgs/commit/d930efdcffbc996aeb49c6d52a4a6c12c44a085e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45481381442/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4g00f5zrmiiwkrrl36bwdfc501alx9n-janus-gateway-1.4.4 \
  /nix/store/q0yin4b8hxlv7ryc02pc16fqd1k9bf0b-janus-gateway-1.4.4-doc \
  /nix/store/w6ixx3pi12zljqimb31fpzpq4d7a962g-ustreamer-6.67 \
  /nix/store/v71dsvzl5npz04npar38pq29kmpq3ssp-janus-gateway-1.4.4-dev \
  /nix/store/fhbwcpn03r6cj9zr7rsh57nw1sxqplmg-janus-gateway-1.4.4-man \
  /nix/store/gy2ifhhdjzdqv8d6nmh1i8hakhziz659-ustreamer-6.67
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4ssnv10a5fc3ry2p65zabgkxfy53rdw-janus-gateway-1.4.4-doc \
  /nix/store/8yjwlqxwf7vk9nf6gf7lxmpwgklnl8bc-janus-gateway-1.4.4 \
  /nix/store/9xm7bjgachl9mj2x1jjd6n1psrvk9bbr-janus-gateway-1.4.4-dev \
  /nix/store/c82qcv20lhyhk02ynrik0nx1cqlskq1c-janus-gateway-1.4.4-man \
  /nix/store/z43b5j65l1arb0m2i4kp13ami973lsa0-ustreamer-6.67 \
  /nix/store/m8f9q9i8i3s70p3zq5kwk037y2jrsj8y-ustreamer-6.67
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- janus-gateway
- python313Packages.ustreamer
- ustreamer (python314Packages.ustreamer)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- janus-gateway
- ustreamer (python314Packages.ustreamer)
- python313Packages.ustreamer
