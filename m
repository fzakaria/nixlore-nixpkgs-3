From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Golang: Minor updates (CVE-2018-6574)
Date: Sat, 10 Feb 2018 20:11:44 +0000
Message-ID: <34819.c364687250@nixpkgs.nixlore.dev>
In-Reply-To: <34819@nixpkgs.nixlore.dev>
References: <34819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34819#issuecomment-364687250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34819&attempt_id=ed76f5af-6e69-45c0-be13-be5643702472)

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
cannot find section .dynamic
error: build of '/nix/store/s7mkvh8ypay1d5dqzrlpnka9x7wjwb4k-go-1.8.7.drv' failed
```
