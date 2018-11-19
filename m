From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.0.0 -> 1.0.1
Date: Mon, 19 Nov 2018 12:16:12 +0000
Message-ID: <50712.c439873824@nixpkgs.nixlore.dev>
In-Reply-To: <50712@nixpkgs.nixlore.dev>
References: <50712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50712#issuecomment-439873824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50712&attempt_id=dd1d224c-9f96-468a-8d22-c8fc3dac7fee)

Attempted: libwebp

Partial log (click to expand)
```
shrinking /nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1/lib/libwebpdemux.so.2.0.5
shrinking /nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1/lib/libwebpmux.so.3.0.3
shrinking /nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1/lib/libwebpdecoder.so.3.0.3
shrinking /nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1/lib/libwebp.so.7.0.3
gzipping man pages under /nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1/lib  /nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1/bin
patching script interpreter paths in /nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1
checking for references to /build/ in /nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1...
/nix/store/n0i72migbqvmr69c5zy5zh8nmp8xadjz-libwebp-1.0.1
```
