From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: 1.14.2 -> 1.16.0
Date: Tue, 27 Feb 2018 05:45:59 +0000
Message-ID: <35785.c368754925@nixpkgs.nixlore.dev>
In-Reply-To: <35785@nixpkgs.nixlore.dev>
References: <35785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35785#issuecomment-368754925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35785&attempt_id=970c6b0c-4cd5-4b01-bbd1-e6418b850b75)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/iznis3q1c0ay1xacnj11v2fkrqjmg28l-libmbim-1.16.0-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iznis3q1c0ay1xacnj11v2fkrqjmg28l-libmbim-1.16.0-dev/lib 
patching script interpreter paths in /nix/store/iznis3q1c0ay1xacnj11v2fkrqjmg28l-libmbim-1.16.0-dev
checking for references to /tmp/nix-build-libmbim-1.16.0.drv-0 in /nix/store/iznis3q1c0ay1xacnj11v2fkrqjmg28l-libmbim-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/lwcck7bhxd952nrqy6ldynkq1j95wn73-libmbim-1.16.0-man
gzipping man pages under /nix/store/lwcck7bhxd952nrqy6ldynkq1j95wn73-libmbim-1.16.0-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lwcck7bhxd952nrqy6ldynkq1j95wn73-libmbim-1.16.0-man
checking for references to /tmp/nix-build-libmbim-1.16.0.drv-0 in /nix/store/lwcck7bhxd952nrqy6ldynkq1j95wn73-libmbim-1.16.0-man...
```
