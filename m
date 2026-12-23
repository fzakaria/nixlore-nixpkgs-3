From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ustream-ssl-mbedtls, libubox-mbedtls: drop
Date: Wed, 23 Dec 2026 20:22:47 +0000
Message-ID: <606602.c8007529766@nixpkgs.nixlore.dev>
In-Reply-To: <606602@nixpkgs.nixlore.dev>
References: <606602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606602#issuecomment-8007529766
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 606602`
Commit: [`743e172acdd22ab34ca88b88b87dc0b64fc15b67`](https://github.com/NixOS/nixpkgs/commit/743e172acdd22ab34ca88b88b87dc0b64fc15b67) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/743e172acdd22ab34ca88b88b87dc0b64fc15b67..pull/606602/head))
Merge: [`7cb09e6cff48edce01b6e264446d8a9a8048947e`](https://github.com/NixOS/nixpkgs/commit/7cb09e6cff48edce01b6e264446d8a9a8048947e)

Triggered by @Letgamer (62446107)
Logs: https://github.com/Letgamer/nixpkgs-review-gha/actions/runs/51429319430/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- libubox-mbedtls
- ustream-ssl-mbedtls
:white_check_mark: 11 packages built:

- libubox
- odhcp6c
- ubus
- uci
- odhcpd
- uclient
- uhttpd
- uqmi
- ustream-ssl
- udebug
- netifd

---
### `aarch64-linux`
:fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- libubox-mbedtls
- ustream-ssl-mbedtls
:x: 3 packages failed to build:

- uclient
- udebug
- netifd
:white_check_mark: 8 packages built:

- libubox
- odhcp6c
- ubus
- uci
- uhttpd
- uqmi
- ustream-ssl
- odhcpd
