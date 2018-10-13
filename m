From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sat, 13 Oct 2018 01:33:04 +0000
Message-ID: <48301.c429500713@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429500713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48301&attempt_id=4f5b13aa-8797-426a-9656-0a20085368d0)

Attempted: monero, xmr-stak

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/758wk1qh168gky41bf496iaqq6f7daja-xmr-stak-2.5.0
shrinking /nix/store/758wk1qh168gky41bf496iaqq6f7daja-xmr-stak-2.5.0/bin/xmr-stak
shrinking /nix/store/758wk1qh168gky41bf496iaqq6f7daja-xmr-stak-2.5.0/bin/libxmrstak_opencl_backend.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/758wk1qh168gky41bf496iaqq6f7daja-xmr-stak-2.5.0/bin
patching script interpreter paths in /nix/store/758wk1qh168gky41bf496iaqq6f7daja-xmr-stak-2.5.0
checking for references to /build in /nix/store/758wk1qh168gky41bf496iaqq6f7daja-xmr-stak-2.5.0...
/nix/store/qk23jisza6mdawj95hgrx41vk9sdvz39-monero-0.13.0.2
/nix/store/758wk1qh168gky41bf496iaqq6f7daja-xmr-stak-2.5.0
```
