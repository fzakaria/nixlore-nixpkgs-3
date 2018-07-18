From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.20.3 -> 1.20.4
Date: Wed, 18 Jul 2018 23:22:38 +0000
Message-ID: <43780.c406104236@nixpkgs.nixlore.dev>
In-Reply-To: <43780@nixpkgs.nixlore.dev>
References: <43780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43780#issuecomment-406104236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43780&attempt_id=a7fb167a-ef8a-48fd-a16e-84175b94c000)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4/lib/cups/filter/.brftopagedbrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
/nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4/lib/cups/filter/.vectortopdf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
/nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4/lib/cups/filter/.rastertopclm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4/lib/cups/filter/.textbrftoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
/nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4/lib/cups/filter/.texttops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4/lib/cups/filter/.imageubrltoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4...
moving /nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4/sbin/* to /nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4/bin
/nix/store/m6r370dhldi5nm1c2di1wihcaxb8k297-cups-filters-1.20.4
```
