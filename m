From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.09.0 -> 6.10.0
Date: Thu, 08 Mar 2018 15:25:22 +0000
Message-ID: <36505.c371520413@nixpkgs.nixlore.dev>
In-Reply-To: <36505@nixpkgs.nixlore.dev>
References: <36505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36505#issuecomment-371520413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36505&attempt_id=7ee77396-a0f2-4f60-8623-7ff0bd01d90b)

Partial log (click to expand)
```
shrinking /nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0/lib/csound/plugins64-6.0/libsystem_call.so
shrinking /nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0/lib/csound/plugins64-6.0/libpvsops.so
shrinking /nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0/lib/csound/plugins64-6.0/libbuchla.so
shrinking /nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0/lib/libcsnd6.so.6.0
shrinking /nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0/lib/libcsound64.so.6.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0/lib  /nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0/bin 
patching script interpreter paths in /nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0
checking for references to /tmp/nix-build-csound-6.10.0.drv-0 in /nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0...
/nix/store/y5y28sldhyh69vy0xxy9y1zajzyzg4ln-csound-6.10.0
```
