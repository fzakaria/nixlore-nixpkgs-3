From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] qpdf: 6.0.0 -> 7.1.1
Date: Tue, 13 Feb 2018 11:59:38 +0000
Message-ID: <34925.c365246400@nixpkgs.nixlore.dev>
In-Reply-To: <34925@nixpkgs.nixlore.dev>
References: <34925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34925#issuecomment-365246400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34925&attempt_id=96eb012c-08ec-4198-8902-138a56d91b2a)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1
shrinking /nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1/bin/zlib-flate
shrinking /nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1/bin/qpdf
shrinking /nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1/lib/libqpdf.so.18.2.1
gzipping man pages under /nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1/share/man/
stripping (with flags -S) in /nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1/lib  /nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1/bin
patching script interpreter paths in /nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1
checking for references to /build in /nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1...
/nix/store/sqqw72bsc1z0y7w90j5fa45vapmnl8q1-qpdf-7.1.1
```
