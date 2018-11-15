From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add licenses
Date: Thu, 15 Nov 2018 08:21:57 +0000
Message-ID: <50371.c438956075@nixpkgs.nixlore.dev>
In-Reply-To: <50371@nixpkgs.nixlore.dev>
References: <50371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50371#issuecomment-438956075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50371&attempt_id=8ea7a31a-cb36-412b-92bc-8c010bce04fb)

Attempted: dash, lkproof, mysql, obexd, pgf, pgfplots, pgtap, pyIRCt, pyMAILt

The following builds were skipped because they don't evaluate on x86_64-linux: samba3

Partial log (click to expand)
```
copying path '/nix/store/aiz8x7r7mf65x3j2wqhyd3lz9mfhd1qp-pgfplots-1.5.1' from 'https://cache.nixos.org'...
/nix/store/cl9k6f583gbkj7f0n2bqcn8wvbi1igsh-dash-0.5.10.2
/nix/store/c1lj8g4hyyq5d2h3cvsd0w9jivka0zcm-lkproof-3.1
/nix/store/vc21fzw9hl5zlkc2vs0dw9sny7x3v728-mariadb-10.2.17
/nix/store/9vyjy1qgas4gdq0avhgmniqlcx4yq0y1-obexd-0.48
/nix/store/b8w7cv3ncck7lggckhx7w1rbz04mcy66-pgf-2.00
/nix/store/aiz8x7r7mf65x3j2wqhyd3lz9mfhd1qp-pgfplots-1.5.1
/nix/store/wp5q8c26idk6aldnqr8dk5cxi4rsc5rc-pgtap-0.99.0
/nix/store/54zhc0b4fw28cyqgvkaymiqq19pkvkzd-pyIRCt-0.4
/nix/store/gdyq91lbvmwfg0x902cg2riqdfybfxpv-pyMAILt-20090101
```
