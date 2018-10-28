From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: 0.8.6 -> 0.9.0
Date: Sun, 28 Oct 2018 10:35:00 +0000
Message-ID: <49306.c433693219@nixpkgs.nixlore.dev>
In-Reply-To: <49306@nixpkgs.nixlore.dev>
References: <49306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49306#issuecomment-433693219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49306&attempt_id=07d92d87-df83-461f-9d0b-317cf9ad58fa)

Attempted: uriparser

Partial log (click to expand)
```
make[1]: Leaving directory '/build/uriparser-0.9.0/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/653f3zkxf8kj5bb9rpzi5bknsk7jxj4c-uriparser-0.9.0
shrinking /nix/store/653f3zkxf8kj5bb9rpzi5bknsk7jxj4c-uriparser-0.9.0/lib/liburiparser.so.1.0.23
shrinking /nix/store/653f3zkxf8kj5bb9rpzi5bknsk7jxj4c-uriparser-0.9.0/bin/uriparse
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/653f3zkxf8kj5bb9rpzi5bknsk7jxj4c-uriparser-0.9.0/lib  /nix/store/653f3zkxf8kj5bb9rpzi5bknsk7jxj4c-uriparser-0.9.0/bin
patching script interpreter paths in /nix/store/653f3zkxf8kj5bb9rpzi5bknsk7jxj4c-uriparser-0.9.0
checking for references to /build in /nix/store/653f3zkxf8kj5bb9rpzi5bknsk7jxj4c-uriparser-0.9.0...
/nix/store/653f3zkxf8kj5bb9rpzi5bknsk7jxj4c-uriparser-0.9.0
```
