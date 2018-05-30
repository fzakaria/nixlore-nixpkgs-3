From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.10 -> 0.23.11
Date: Wed, 30 May 2018 23:54:18 +0000
Message-ID: <41271.c393355985@nixpkgs.nixlore.dev>
In-Reply-To: <41271@nixpkgs.nixlore.dev>
References: <41271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41271#issuecomment-393355985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41271&attempt_id=019886e9-9bef-4b39-bdee-b5fee05f4757)

Attempted: p11-kit

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/9whclrmrld36nawkkdshhj636jlh1cdm-p11-kit-0.23.11
/nix/store/9whclrmrld36nawkkdshhj636jlh1cdm-p11-kit-0.23.11/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9whclrmrld36nawkkdshhj636jlh1cdm-p11-kit-0.23.11...
shrinking RPATHs of ELF executables and libraries in /nix/store/694k66r526yqpn2h7kk6b5pc8mgfi4f1-p11-kit-0.23.11-dev
shrinking /nix/store/694k66r526yqpn2h7kk6b5pc8mgfi4f1-p11-kit-0.23.11-dev/bin/p11-kit
shrinking /nix/store/694k66r526yqpn2h7kk6b5pc8mgfi4f1-p11-kit-0.23.11-dev/bin/trust
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/694k66r526yqpn2h7kk6b5pc8mgfi4f1-p11-kit-0.23.11-dev/lib  /nix/store/694k66r526yqpn2h7kk6b5pc8mgfi4f1-p11-kit-0.23.11-dev/bin
patching script interpreter paths in /nix/store/694k66r526yqpn2h7kk6b5pc8mgfi4f1-p11-kit-0.23.11-dev
checking for references to /build in /nix/store/694k66r526yqpn2h7kk6b5pc8mgfi4f1-p11-kit-0.23.11-dev...
```
