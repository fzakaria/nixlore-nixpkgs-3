From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-sh: 2.7.8 -> 2.7.9
Date: Sun, 22 Jul 2018 04:03:49 +0000
Message-ID: <43951.c406839484@nixpkgs.nixlore.dev>
In-Reply-To: <43951@nixpkgs.nixlore.dev>
References: <43951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43951#issuecomment-406839484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43951&attempt_id=c27729be-42d8-4487-b93d-8e1690ac428b)

Attempted: acme-sh

Partial log (click to expand)
```
/nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9/libexec/dnsapi/dns_da.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9/libexec/dnsapi/dns_lexicon.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9/libexec/dnsapi/dns_namesilo.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9/libexec/dnsapi/dns_vscale.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9/libexec/dnsapi/dns_do.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9/libexec/dnsapi/dns_myapi.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9/libexec/dnsapi/dns_dp.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9/libexec/acme.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9...
/nix/store/c8fgg86m331qvdxihly2zsm8v40flcnh-acme.sh-2.7.9
```
