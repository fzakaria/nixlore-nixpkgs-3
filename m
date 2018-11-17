From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidsoap: make it find ladspa plugins
Date: Sat, 17 Nov 2018 14:24:05 +0000
Message-ID: <49891.c439620841@nixpkgs.nixlore.dev>
In-Reply-To: <49891@nixpkgs.nixlore.dev>
References: <49891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49891#issuecomment-439620841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49891&attempt_id=2b9aaa1b-e22e-4780-9e7c-c4bd77c23bc3)

Attempted: liquidsoap

Partial log (click to expand)
```
make[1]: Leaving directory '/build/liquidsoap-1.3.4-full/liquidsoap-1.3.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9kn8a9f2nd4lchpf7f1bmvgjkp0qfm7j-liquidsoap-full-1.3.4
shrinking /nix/store/9kn8a9f2nd4lchpf7f1bmvgjkp0qfm7j-liquidsoap-full-1.3.4/bin/liquidsoap
gzipping man pages under /nix/store/9kn8a9f2nd4lchpf7f1bmvgjkp0qfm7j-liquidsoap-full-1.3.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9kn8a9f2nd4lchpf7f1bmvgjkp0qfm7j-liquidsoap-full-1.3.4/lib  /nix/store/9kn8a9f2nd4lchpf7f1bmvgjkp0qfm7j-liquidsoap-full-1.3.4/bin
patching script interpreter paths in /nix/store/9kn8a9f2nd4lchpf7f1bmvgjkp0qfm7j-liquidsoap-full-1.3.4
checking for references to /build in /nix/store/9kn8a9f2nd4lchpf7f1bmvgjkp0qfm7j-liquidsoap-full-1.3.4...
/nix/store/9kn8a9f2nd4lchpf7f1bmvgjkp0qfm7j-liquidsoap-full-1.3.4
```
