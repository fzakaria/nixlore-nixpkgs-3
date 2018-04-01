From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.9 -> 1.1.10
Date: Sun, 01 Apr 2018 05:24:06 +0000
Message-ID: <37185.c377755324@nixpkgs.nixlore.dev>
In-Reply-To: <37185@nixpkgs.nixlore.dev>
References: <37185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37185#issuecomment-377755324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37185&attempt_id=1dbbd7b8-2ed7-45db-bf93-9493f0382992)

Attempted: fluidsynth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10
shrinking /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10/bin/fluidsynth
shrinking /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10/lib64/libfluidsynth.so.1.7.1
gzipping man pages under /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10/lib64  /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10/bin
patching script interpreter paths in /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10
checking for references to /build in /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10...
moving /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10/lib64/* to /nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10/lib
/nix/store/kfbnywszfnl202jhd6d8hr6s0kirwchv-fluidsynth-1.1.10
```
