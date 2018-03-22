From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Thu, 22 Mar 2018 23:03:04 +0000
Message-ID: <37668.c375485577@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-375485577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=2704fb1d-64bd-4dff-9289-d3ed00238dfb)

Attempted: libvpx

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/lsc9yz57hyvaf3pn3rj0c4f9sjgm778q-libvpx-1.7.0-dev/lib
patching script interpreter paths in /nix/store/lsc9yz57hyvaf3pn3rj0c4f9sjgm778q-libvpx-1.7.0-dev
checking for references to /build in /nix/store/lsc9yz57hyvaf3pn3rj0c4f9sjgm778q-libvpx-1.7.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5lbcxqhvmbk4lrjxhhlg9dm1c0fdwv24-libvpx-1.7.0
shrinking /nix/store/5lbcxqhvmbk4lrjxhhlg9dm1c0fdwv24-libvpx-1.7.0/lib/libvpx.so.5.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5lbcxqhvmbk4lrjxhhlg9dm1c0fdwv24-libvpx-1.7.0/lib
patching script interpreter paths in /nix/store/5lbcxqhvmbk4lrjxhhlg9dm1c0fdwv24-libvpx-1.7.0
checking for references to /build in /nix/store/5lbcxqhvmbk4lrjxhhlg9dm1c0fdwv24-libvpx-1.7.0...
/nix/store/pvzhvn372k3vksd5da0863jxaxmvqxa1-libvpx-1.7.0-bin
```
