From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tudu: 0.10 -> 0.10.2
Date: Wed, 28 Feb 2018 05:02:54 +0000
Message-ID: <36070.c369122521@nixpkgs.nixlore.dev>
In-Reply-To: <36070@nixpkgs.nixlore.dev>
References: <36070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36070#issuecomment-369122521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36070&attempt_id=5952ec64-8516-4f04-9747-311c0d4257f6)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-tudu-0.10.2.drv-0/tudu-0.10.2/data'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kiyy2m9ck5hgnw5y1cvs77y2465r7cag-tudu-0.10.2
shrinking /nix/store/kiyy2m9ck5hgnw5y1cvs77y2465r7cag-tudu-0.10.2/bin/tudu
gzipping man pages under /nix/store/kiyy2m9ck5hgnw5y1cvs77y2465r7cag-tudu-0.10.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kiyy2m9ck5hgnw5y1cvs77y2465r7cag-tudu-0.10.2/bin 
patching script interpreter paths in /nix/store/kiyy2m9ck5hgnw5y1cvs77y2465r7cag-tudu-0.10.2
checking for references to /tmp/nix-build-tudu-0.10.2.drv-0 in /nix/store/kiyy2m9ck5hgnw5y1cvs77y2465r7cag-tudu-0.10.2...
/nix/store/kiyy2m9ck5hgnw5y1cvs77y2465r7cag-tudu-0.10.2
```
