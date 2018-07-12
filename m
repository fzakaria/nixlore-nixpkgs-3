From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: 3.0.0 -> 3.0.2
Date: Thu, 12 Jul 2018 12:22:01 +0000
Message-ID: <43406.c404493519@nixpkgs.nixlore.dev>
In-Reply-To: <43406@nixpkgs.nixlore.dev>
References: <43406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43406#issuecomment-404493519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43406&attempt_id=88377d9c-2311-47a8-902d-8657e4104652)

Attempted: libmodsecurity

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c8s7gdv2w0fcrp54pimbd379fd011rbg-libmodsecurity-3.0.2
shrinking /nix/store/c8s7gdv2w0fcrp54pimbd379fd011rbg-libmodsecurity-3.0.2/lib/libmodsecurity.so.3.0.2
shrinking /nix/store/c8s7gdv2w0fcrp54pimbd379fd011rbg-libmodsecurity-3.0.2/bin/modsec-rules-check
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c8s7gdv2w0fcrp54pimbd379fd011rbg-libmodsecurity-3.0.2/lib  /nix/store/c8s7gdv2w0fcrp54pimbd379fd011rbg-libmodsecurity-3.0.2/bin
patching script interpreter paths in /nix/store/c8s7gdv2w0fcrp54pimbd379fd011rbg-libmodsecurity-3.0.2
checking for references to /build in /nix/store/c8s7gdv2w0fcrp54pimbd379fd011rbg-libmodsecurity-3.0.2...
/nix/store/c8s7gdv2w0fcrp54pimbd379fd011rbg-libmodsecurity-3.0.2
```
