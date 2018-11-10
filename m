From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.18 -> 1.18.1
Date: Sat, 10 Nov 2018 05:19:15 +0000
Message-ID: <50124.c437559440@nixpkgs.nixlore.dev>
In-Reply-To: <50124@nixpkgs.nixlore.dev>
References: <50124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50124#issuecomment-437559440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50124&attempt_id=48f2129a-a659-4a7c-a2c0-bb083f417404)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1/bin/gdbm_dump
shrinking /nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1/bin/gdbmtool
shrinking /nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1/bin/gdbm_load
gzipping man pages under /nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1/lib  /nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1/bin
patching script interpreter paths in /nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1
checking for references to /build in /nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1...
/nix/store/ls2axq3n6dyhbv5zirbkjxahhkl50w3v-gdbm-1.18.1
```
