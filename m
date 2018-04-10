From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: Install shell completion scripts
Date: Tue, 10 Apr 2018 10:33:25 +0000
Message-ID: <38678.c380052994@nixpkgs.nixlore.dev>
In-Reply-To: <38678@nixpkgs.nixlore.dev>
References: <38678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38678#issuecomment-380052994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38678&attempt_id=a9a09e0a-dd50-4d5a-9cbd-1b4a0c006d63)

Attempted: gopass

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/fqafc5yqxfrzm6hlw9iv7wj36q6gcy58-gopass-1.6.11-bin
checking for references to /build in /nix/store/fqafc5yqxfrzm6hlw9iv7wj36q6gcy58-gopass-1.6.11-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/697kwhrapdzcqrp0ksqq2gylpad6clpy-gopass-1.6.11
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/697kwhrapdzcqrp0ksqq2gylpad6clpy-gopass-1.6.11
/nix/store/697kwhrapdzcqrp0ksqq2gylpad6clpy-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/github.com/gdamore/tcell/terminfo/mkdatabase.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/697kwhrapdzcqrp0ksqq2gylpad6clpy-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/697kwhrapdzcqrp0ksqq2gylpad6clpy-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/697kwhrapdzcqrp0ksqq2gylpad6clpy-gopass-1.6.11...
/nix/store/fqafc5yqxfrzm6hlw9iv7wj36q6gcy58-gopass-1.6.11-bin
```
