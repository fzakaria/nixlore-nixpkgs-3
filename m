From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: 18.06.0->18.10.0
Date: Mon, 08 Oct 2018 19:20:31 +0000
Message-ID: <48067.c427949908@nixpkgs.nixlore.dev>
In-Reply-To: <48067@nixpkgs.nixlore.dev>
References: <48067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48067#issuecomment-427949908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48067&attempt_id=c00db480-0e74-43a9-9a45-1d076669a622)

Attempted: limesuite

Partial log (click to expand)
```
shrinking /nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0/bin/LimeSuiteGUI
shrinking /nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0/lib/SoapySDR/modules0.6/libLMS7Support.so
shrinking /nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0/lib/libLimeSuite.so.18.10.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0/lib  /nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0/bin
patching script interpreter paths in /nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0
/nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0/share/Lime/Desktop/uninstall: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0/share/Lime/Desktop/install: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0...
/nix/store/wnhj122qdqc2kxbh2npdw4krm8qc6iyk-limesuite-18.10.0
```
