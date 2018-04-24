From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm-extra: 1.2.5 -> 1.3.0
Date: Tue, 24 Apr 2018 19:36:46 +0000
Message-ID: <39428.c384053914@nixpkgs.nixlore.dev>
In-Reply-To: <39428@nixpkgs.nixlore.dev>
References: <39428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39428#issuecomment-384053914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39428&attempt_id=c460dfa2-5336-456d-aeca-d4dc5f0d1062)

Attempted: libfm-extra

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ni29s95gw5kaxg2lwgn321nbsvmiwck2-libfm-extra-1.3.0
shrinking /nix/store/ni29s95gw5kaxg2lwgn321nbsvmiwck2-libfm-extra-1.3.0/lib/libfm-extra.so.4.1.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ni29s95gw5kaxg2lwgn321nbsvmiwck2-libfm-extra-1.3.0/lib
patching script interpreter paths in /nix/store/ni29s95gw5kaxg2lwgn321nbsvmiwck2-libfm-extra-1.3.0
checking for references to /build in /nix/store/ni29s95gw5kaxg2lwgn321nbsvmiwck2-libfm-extra-1.3.0...
/nix/store/ni29s95gw5kaxg2lwgn321nbsvmiwck2-libfm-extra-1.3.0
```
