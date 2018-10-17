From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Monero for upcoming hard fork [fix]
Date: Wed, 17 Oct 2018 17:04:05 +0000
Message-ID: <48634.c430709191@nixpkgs.nixlore.dev>
In-Reply-To: <48634@nixpkgs.nixlore.dev>
References: <48634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48634#issuecomment-430709191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48634&attempt_id=1ddc69cc-304d-4b2e-94fa-401e1471ae86)

Attempted: monero, monero-gui

Partial log (click to expand)
```
shrinking /nix/store/8d511dskd7zga7ix2imzxnzc16wr448a-monero-gui-0.13.0.3/bin/monero-wallet-gui
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8d511dskd7zga7ix2imzxnzc16wr448a-monero-gui-0.13.0.3/bin
patching script interpreter paths in /nix/store/8d511dskd7zga7ix2imzxnzc16wr448a-monero-gui-0.13.0.3
checking for references to /build in /nix/store/8d511dskd7zga7ix2imzxnzc16wr448a-monero-gui-0.13.0.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/8n2wpd9z4sfwps6x9z6ffhsbxgy7dhlr-monero-0.13.0.3
/nix/store/8d511dskd7zga7ix2imzxnzc16wr448a-monero-gui-0.13.0.3
```
