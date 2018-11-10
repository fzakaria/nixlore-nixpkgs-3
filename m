From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.11 -> 2.0.1
Date: Sat, 10 Nov 2018 06:31:31 +0000
Message-ID: <50129.c437562413@nixpkgs.nixlore.dev>
In-Reply-To: <50129@nixpkgs.nixlore.dev>
References: <50129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50129#issuecomment-437562413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50129&attempt_id=5fd53552-6635-4f58-a16a-e458476efc10)

Attempted: fluidsynth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1
shrinking /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1/lib64/libfluidsynth.so.2.0.1
shrinking /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1/bin/fluidsynth
gzipping man pages under /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1/lib64  /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1/bin
patching script interpreter paths in /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1
checking for references to /build in /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1...
moving /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1/lib64/* to /nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1/lib
/nix/store/5xc70imicv4fsf8ds7vsygy1ixhw0k6q-fluidsynth-2.0.1
```
