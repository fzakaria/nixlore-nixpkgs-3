From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: make it useable as a python library
Date: Sun, 13 May 2018 09:58:45 +0000
Message-ID: <40426.c388614951@nixpkgs.nixlore.dev>
In-Reply-To: <40426@nixpkgs.nixlore.dev>
References: <40426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40426#issuecomment-388614951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40426&attempt_id=de2c97df-49aa-4c11-b8dd-67554f781f8d)

The following builds were skipped because they don't evaluate on x86_64-linux: linuxPackages.bcc

Partial log (click to expand)
```
Cannot nix-instantiate `linuxPackages.bcc' because:
error: while evaluating the attribute 'postPatch' of the derivation 'bcc-0.5.0' at /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/pkgs/stdenv/generic/make-derivation.nix:148:11:
getting status of '/home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/pkgs/os-specific/linux/bcc/libbcc-path.patch': No such file or directory

```
