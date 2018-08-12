From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: linux: inherit texinfo in stage4 instead of the final stdenv
Date: Sun, 12 Aug 2018 12:44:41 +0000
Message-ID: <44932.c412340436@nixpkgs.nixlore.dev>
In-Reply-To: <44932@nixpkgs.nixlore.dev>
References: <44932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44932#issuecomment-412340436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44932&attempt_id=1c3d7347-b181-4d10-8c87-93cffed6b4ba)

Attempted: stdenv

Partial log (click to expand)
```
  /nix/store/k6zmqnfbkcbaar2vma74my8ifs2wb1dd-hook.drv
  /nix/store/kj2x8274xsdnyjh6r8js3n47rj05bwhj-paxctl-0.9.drv
  /nix/store/nib96jq7h34asbamqj579z7l5vmm754k-findutils-4.6.0.drv
  /nix/store/plx9grnlwr2qk8sc74j61aba6yxqfl7c-diffutils-3.6.drv
  /nix/store/x16qdn5fy5fmz2hlsv80qa5rkimqqv10-gnutar-1.30.drv
  /nix/store/xnph8x0d470hmigc6g1hlypdkg4wg1ky-gzip-1.9.drv
  /nix/store/xrg4y2i2agc0740w5779s5dpsggcipj9-gawk-4.2.1.drv
  /nix/store/h2nq8mcgyjlhv43xsymmjjrp33wpxydk-stdenv-linux.drv
waiting for locks or build slots...
/nix/store/w17lnzqv4jyq2yz60pfv5f5ksb84i1pg-stdenv-linux
```
