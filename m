From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: 2.19 -> 2.20
Date: Fri, 12 Oct 2018 20:55:58 +0000
Message-ID: <47770.c429459618@nixpkgs.nixlore.dev>
In-Reply-To: <47770@nixpkgs.nixlore.dev>
References: <47770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47770#issuecomment-429459618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47770&attempt_id=b7189991-a980-4284-b86e-c3d8835cdee0)

Attempted: udisks2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fi4djad4xw2vz65yqz5xmikc3lckiwpn-udisks-2.8.1-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fi4djad4xw2vz65yqz5xmikc3lckiwpn-udisks-2.8.1-dev/lib
patching script interpreter paths in /nix/store/fi4djad4xw2vz65yqz5xmikc3lckiwpn-udisks-2.8.1-dev
checking for references to /build in /nix/store/fi4djad4xw2vz65yqz5xmikc3lckiwpn-udisks-2.8.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/52pm6v4ffcyai8gzwdzh256dcd6jk4ad-udisks-2.8.1-devdoc
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/52pm6v4ffcyai8gzwdzh256dcd6jk4ad-udisks-2.8.1-devdoc
checking for references to /build in /nix/store/52pm6v4ffcyai8gzwdzh256dcd6jk4ad-udisks-2.8.1-devdoc...
/nix/store/f24svpb06pac7h4hdaw8ri7xcw2axik6-udisks-2.8.1
```
