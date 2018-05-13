From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kernel: config: fix DEBUG_INFO setting
Date: Sun, 13 May 2018 02:13:58 +0000
Message-ID: <40419.c388596009@nixpkgs.nixlore.dev>
In-Reply-To: <40419@nixpkgs.nixlore.dev>
References: <40419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40419#issuecomment-388596009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40419&attempt_id=04aa9589-4d65-4c0a-994e-f698a8dc3d7a)

Attempted: linuxPackages.kernel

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
/nix/store/gbdnjx2ad947ii2k3hk130d2dyngwlsf-linux-4.14.40
```
