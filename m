From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add headers output
Date: Tue, 13 Mar 2018 18:06:46 +0000
Message-ID: <36910.c372763330@nixpkgs.nixlore.dev>
In-Reply-To: <36910@nixpkgs.nixlore.dev>
References: <36910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36910#issuecomment-372763330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36910&attempt_id=a5d31e8a-15d2-4d0d-be0b-6af71642f80d)

Attempted: nodejs

Partial log (click to expand)
```
gzipping man pages under /nix/store/343l96crk0v9c2hmlpn66964lhydg4q9-nodejs-6.13.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/343l96crk0v9c2hmlpn66964lhydg4q9-nodejs-6.13.0/lib  /nix/store/343l96crk0v9c2hmlpn66964lhydg4q9-nodejs-6.13.0/bin
patching script interpreter paths in /nix/store/343l96crk0v9c2hmlpn66964lhydg4q9-nodejs-6.13.0
checking for references to /build in /nix/store/343l96crk0v9c2hmlpn66964lhydg4q9-nodejs-6.13.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/6d07rvvijzsxj5qaml5vsg82yw3wdyav-nodejs-6.13.0-headers
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6d07rvvijzsxj5qaml5vsg82yw3wdyav-nodejs-6.13.0-headers
checking for references to /build in /nix/store/6d07rvvijzsxj5qaml5vsg82yw3wdyav-nodejs-6.13.0-headers...
/nix/store/343l96crk0v9c2hmlpn66964lhydg4q9-nodejs-6.13.0
```
