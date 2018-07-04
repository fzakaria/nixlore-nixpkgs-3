From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.mlt: 6.8.0 -> 6.10.0
Date: Wed, 04 Jul 2018 04:36:55 +0000
Message-ID: <42976.c402360639@nixpkgs.nixlore.dev>
In-Reply-To: <42976@nixpkgs.nixlore.dev>
References: <42976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42976#issuecomment-402360639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42976&attempt_id=ad3aeac7-96e8-4e7c-9cd4-c99ece3258c8)

Attempted: libsForQt5.mlt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/49aq2agw9q8fa1p7js9l2yf478235afr-mlt-6.10.0/lib  /nix/store/49aq2agw9q8fa1p7js9l2yf478235afr-mlt-6.10.0/bin
patching script interpreter paths in /nix/store/49aq2agw9q8fa1p7js9l2yf478235afr-mlt-6.10.0
checking for references to /build in /nix/store/49aq2agw9q8fa1p7js9l2yf478235afr-mlt-6.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/xhm0kjn7l59yf69l8x0pyzqkqs5232mn-mlt-6.10.0-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xhm0kjn7l59yf69l8x0pyzqkqs5232mn-mlt-6.10.0-dev/lib
patching script interpreter paths in /nix/store/xhm0kjn7l59yf69l8x0pyzqkqs5232mn-mlt-6.10.0-dev
checking for references to /build in /nix/store/xhm0kjn7l59yf69l8x0pyzqkqs5232mn-mlt-6.10.0-dev...
postPatchMkspecs
/nix/store/49aq2agw9q8fa1p7js9l2yf478235afr-mlt-6.10.0
```
