From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.9 -> 1.1.10
Date: Sun, 01 Apr 2018 04:18:06 +0000
Message-ID: <37185.c377742576@nixpkgs.nixlore.dev>
In-Reply-To: <37185@nixpkgs.nixlore.dev>
References: <37185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37185#issuecomment-377742576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37185&attempt_id=bb142c9f-f7df-4b73-b5e5-13ac74bb6b2c)

Attempted: fluidsynth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10
shrinking /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10/lib64/libfluidsynth.so.1.7.1
shrinking /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10/bin/fluidsynth
gzipping man pages under /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10/lib64  /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10/bin
patching script interpreter paths in /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10
checking for references to /build in /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10...
moving /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10/lib64/* to /nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10/lib
/nix/store/wyanqrdy2qpv4zmdw8c05cx7izms5rhg-fluidsynth-1.1.10
```
