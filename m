From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.9 -> 1.1.10
Date: Fri, 16 Mar 2018 18:32:07 +0000
Message-ID: <37185.c373805615@nixpkgs.nixlore.dev>
In-Reply-To: <37185@nixpkgs.nixlore.dev>
References: <37185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37185#issuecomment-373805615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37185&attempt_id=103324f5-ccd6-416b-a8eb-04e5f1376f25)

Attempted: fluidsynth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10
shrinking /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10/lib64/libfluidsynth.so.1.7.1
shrinking /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10/bin/fluidsynth
gzipping man pages under /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10/lib64  /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10/bin
patching script interpreter paths in /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10
checking for references to /build in /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10...
moving /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10/lib64/* to /nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10/lib
/nix/store/23kh3gax6a023mi2r3q31fd1mixa1k14-fluidsynth-1.1.10
```
