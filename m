From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliquer: init at 1.21
Date: Sat, 14 Apr 2018 15:39:52 +0000
Message-ID: <38795.c381337833@nixpkgs.nixlore.dev>
In-Reply-To: <38795@nixpkgs.nixlore.dev>
References: <38795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38795#issuecomment-381337833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38795&attempt_id=c5a48e68-99f4-4b97-ba6c-85690cb95040)

Attempted: cliquer

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/52cr58xkzncvlgjhgrmj95772d94may6-cliquer-1.21
shrinking /nix/store/52cr58xkzncvlgjhgrmj95772d94may6-cliquer-1.21/lib/libcliquer.so.1.0.21
shrinking /nix/store/52cr58xkzncvlgjhgrmj95772d94may6-cliquer-1.21/bin/cl
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/52cr58xkzncvlgjhgrmj95772d94may6-cliquer-1.21/lib  /nix/store/52cr58xkzncvlgjhgrmj95772d94may6-cliquer-1.21/bin 
patching script interpreter paths in /nix/store/52cr58xkzncvlgjhgrmj95772d94may6-cliquer-1.21
checking for references to /build in /nix/store/52cr58xkzncvlgjhgrmj95772d94may6-cliquer-1.21...
/nix/store/52cr58xkzncvlgjhgrmj95772d94may6-cliquer-1.21
```
