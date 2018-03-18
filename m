From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [17.09] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 22:25:32 +0000
Message-ID: <37313.c374057979@nixpkgs.nixlore.dev>
In-Reply-To: <37313@nixpkgs.nixlore.dev>
References: <37313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37313#issuecomment-374057979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37313&attempt_id=4d3d8ba3-cdf5-4674-bb0a-2b81f015a2d7)

Attempted: nspr

Partial log (click to expand)
```
shrinking /nix/store/7zs581l2vpk74wwfsi9qihwcbwfgan7w-nspr-4.18/lib/libnspr4.so
stripping (with flags -S) in /nix/store/7zs581l2vpk74wwfsi9qihwcbwfgan7w-nspr-4.18/lib
patching script interpreter paths in /nix/store/7zs581l2vpk74wwfsi9qihwcbwfgan7w-nspr-4.18
checking for references to /build in /nix/store/7zs581l2vpk74wwfsi9qihwcbwfgan7w-nspr-4.18...
shrinking RPATHs of ELF executables and libraries in /nix/store/qzhsigizbk5i8rxa89rax5wyqnq2cpfs-nspr-4.18-dev
stripping (with flags -S) in /nix/store/qzhsigizbk5i8rxa89rax5wyqnq2cpfs-nspr-4.18-dev/lib  /nix/store/qzhsigizbk5i8rxa89rax5wyqnq2cpfs-nspr-4.18-dev/bin
patching script interpreter paths in /nix/store/qzhsigizbk5i8rxa89rax5wyqnq2cpfs-nspr-4.18-dev
/nix/store/qzhsigizbk5i8rxa89rax5wyqnq2cpfs-nspr-4.18-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/7b94zsymp6g5rzp2pgwhpkw0idjg52x5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qzhsigizbk5i8rxa89rax5wyqnq2cpfs-nspr-4.18-dev...
/nix/store/7zs581l2vpk74wwfsi9qihwcbwfgan7w-nspr-4.18
```
