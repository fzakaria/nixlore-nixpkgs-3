From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.17 -> 4.18
Date: Sun, 04 Mar 2018 18:17:02 +0000
Message-ID: <35926.c370250691@nixpkgs.nixlore.dev>
In-Reply-To: <35926@nixpkgs.nixlore.dev>
References: <35926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35926#issuecomment-370250691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35926&attempt_id=4a3bc91b-754d-4744-8cd3-2c915042f1a1)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/a0l4pzvz2fy1s8w7zw1m2w3bp1i2br66-nspr-4.18/lib 
patching script interpreter paths in /nix/store/a0l4pzvz2fy1s8w7zw1m2w3bp1i2br66-nspr-4.18
checking for references to /tmp/nix-build-nspr-4.18.drv-0 in /nix/store/a0l4pzvz2fy1s8w7zw1m2w3bp1i2br66-nspr-4.18...
shrinking RPATHs of ELF executables and libraries in /nix/store/3yi1j5cmvpnvm0ycilb0igscqh9i1p2g-nspr-4.18-dev
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3yi1j5cmvpnvm0ycilb0igscqh9i1p2g-nspr-4.18-dev/lib  /nix/store/3yi1j5cmvpnvm0ycilb0igscqh9i1p2g-nspr-4.18-dev/bin 
patching script interpreter paths in /nix/store/3yi1j5cmvpnvm0ycilb0igscqh9i1p2g-nspr-4.18-dev
/nix/store/3yi1j5cmvpnvm0ycilb0igscqh9i1p2g-nspr-4.18-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/3h5ws22zd5cszwxajms8f5hkv4v3pvzc-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-nspr-4.18.drv-0 in /nix/store/3yi1j5cmvpnvm0ycilb0igscqh9i1p2g-nspr-4.18-dev...
/nix/store/a0l4pzvz2fy1s8w7zw1m2w3bp1i2br66-nspr-4.18
```
