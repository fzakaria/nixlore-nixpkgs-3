From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.2 -> 18.3
Date: Mon, 07 May 2018 04:27:24 +0000
Message-ID: <40061.c386954251@nixpkgs.nixlore.dev>
In-Reply-To: <40061@nixpkgs.nixlore.dev>
References: <40061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40061#issuecomment-386954251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40061&attempt_id=5987b7d1-5ef9-4057-b13c-af5f685c389f)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d2i0dd4hir33rsihcmd46dj22w0g4irn-snd-18.3
shrinking /nix/store/d2i0dd4hir33rsihcmd46dj22w0g4irn-snd-18.3/bin/snd
gzipping man pages under /nix/store/d2i0dd4hir33rsihcmd46dj22w0g4irn-snd-18.3/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2i0dd4hir33rsihcmd46dj22w0g4irn-snd-18.3/bin
patching script interpreter paths in /nix/store/d2i0dd4hir33rsihcmd46dj22w0g4irn-snd-18.3
checking for references to /build in /nix/store/d2i0dd4hir33rsihcmd46dj22w0g4irn-snd-18.3...
/nix/store/d2i0dd4hir33rsihcmd46dj22w0g4irn-snd-18.3
```
