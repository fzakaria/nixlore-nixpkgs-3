From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: 2.2.1 -> 2.2.2
Date: Mon, 19 Nov 2018 18:18:36 +0000
Message-ID: <50761.c439991362@nixpkgs.nixlore.dev>
In-Reply-To: <50761@nixpkgs.nixlore.dev>
References: <50761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50761#issuecomment-439991362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50761&attempt_id=4a92f411-7463-4f18-b79f-3938e3c7a3e8)

Attempted: gflags

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xh4g57shi4mvljaw0zxmlh6b7z2i5da6-google-gflags-2.2.2
shrinking /nix/store/xh4g57shi4mvljaw0zxmlh6b7z2i5da6-google-gflags-2.2.2/lib/libgflags_nothreads.so.2.2.2
shrinking /nix/store/xh4g57shi4mvljaw0zxmlh6b7z2i5da6-google-gflags-2.2.2/lib/libgflags.so.2.2.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xh4g57shi4mvljaw0zxmlh6b7z2i5da6-google-gflags-2.2.2/lib  /nix/store/xh4g57shi4mvljaw0zxmlh6b7z2i5da6-google-gflags-2.2.2/bin
patching script interpreter paths in /nix/store/xh4g57shi4mvljaw0zxmlh6b7z2i5da6-google-gflags-2.2.2
/nix/store/xh4g57shi4mvljaw0zxmlh6b7z2i5da6-google-gflags-2.2.2/bin/gflags_completions.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xh4g57shi4mvljaw0zxmlh6b7z2i5da6-google-gflags-2.2.2...
/nix/store/xh4g57shi4mvljaw0zxmlh6b7z2i5da6-google-gflags-2.2.2
```
