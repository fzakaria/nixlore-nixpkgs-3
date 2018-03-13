From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add headers output
Date: Tue, 13 Mar 2018 16:28:51 +0000
Message-ID: <36910.c372728910@nixpkgs.nixlore.dev>
In-Reply-To: <36910@nixpkgs.nixlore.dev>
References: <36910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36910#issuecomment-372728910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36910&attempt_id=48842f6d-293b-4803-9208-6b7e0cfff732)

Attempted: nodejs

Partial log (click to expand)
```
gzipping man pages under /nix/store/1rpsbb1n4bn04x8bcds69vpnhynhyfwg-nodejs-6.13.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1rpsbb1n4bn04x8bcds69vpnhynhyfwg-nodejs-6.13.0/lib  /nix/store/1rpsbb1n4bn04x8bcds69vpnhynhyfwg-nodejs-6.13.0/bin
patching script interpreter paths in /nix/store/1rpsbb1n4bn04x8bcds69vpnhynhyfwg-nodejs-6.13.0
checking for references to /build in /nix/store/1rpsbb1n4bn04x8bcds69vpnhynhyfwg-nodejs-6.13.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/rjpsqvjp62f499zms0c41grs5r1wqaxr-nodejs-6.13.0-headers
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/rjpsqvjp62f499zms0c41grs5r1wqaxr-nodejs-6.13.0-headers
checking for references to /build in /nix/store/rjpsqvjp62f499zms0c41grs5r1wqaxr-nodejs-6.13.0-headers...
/nix/store/1rpsbb1n4bn04x8bcds69vpnhynhyfwg-nodejs-6.13.0
```
