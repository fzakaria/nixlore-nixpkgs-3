From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add licenses
Date: Thu, 15 Nov 2018 08:20:54 +0000
Message-ID: <50371.c438955810@nixpkgs.nixlore.dev>
In-Reply-To: <50371@nixpkgs.nixlore.dev>
References: <50371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50371#issuecomment-438955810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50371&attempt_id=771cf2ed-32d0-4ce3-a13b-eae56001527f)

Attempted: dash, lkproof, mysql, obexd, pgf, pgfplots, pgtap, pyIRCt, pyMAILt

The following builds were skipped because they don't evaluate on aarch64-linux: samba3

Partial log (click to expand)
```
copying path '/nix/store/s7khzym5pama92cvg3yhgp5f831h80m0-pgfplots-1.5.1' from 'https://cache.nixos.org'...
/nix/store/x6hhb7cdg12l4nhypjg0cq6zhvwrhww8-dash-0.5.10.2
/nix/store/jmbc3byz04r3i8azqry3rhfzi54yr9g2-lkproof-3.1
/nix/store/17k4f9346baw7yn54k3sycqinbb327zb-mariadb-10.2.17
/nix/store/qll8jxncs0l7d8ijx09vw9r1ygkfcg0l-obexd-0.48
/nix/store/4xv8r20lj0lra992zma31xjr6r926zlw-pgf-2.00
/nix/store/s7khzym5pama92cvg3yhgp5f831h80m0-pgfplots-1.5.1
/nix/store/cnh5lxa9yvygjjs66npm6lqzv9kmvs73-pgtap-0.99.0
/nix/store/5phbvi6xc851jqryz99lp572q6p05msg-pyIRCt-0.4
/nix/store/xpmmw4wnswb3n0hghvgbjd4dm0zss3y7-pyMAILt-20090101
```
