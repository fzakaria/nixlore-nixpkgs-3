From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.12 -> 0.23.13
Date: Fri, 17 Aug 2018 03:25:47 +0000
Message-ID: <45174.c413747116@nixpkgs.nixlore.dev>
In-Reply-To: <45174@nixpkgs.nixlore.dev>
References: <45174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45174#issuecomment-413747116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45174&attempt_id=6c1a2f4d-0d61-4577-b5c6-9985b455578b)

Attempted: p11-kit

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/d1aadk8ngksx7r74nm6pd97m4i59x9af-p11-kit-0.23.13
/nix/store/d1aadk8ngksx7r74nm6pd97m4i59x9af-p11-kit-0.23.13/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/d1aadk8ngksx7r74nm6pd97m4i59x9af-p11-kit-0.23.13...
shrinking RPATHs of ELF executables and libraries in /nix/store/zdwpxl8p13m5ahyi4h612giwllsjbfj7-p11-kit-0.23.13-dev
shrinking /nix/store/zdwpxl8p13m5ahyi4h612giwllsjbfj7-p11-kit-0.23.13-dev/bin/p11-kit
shrinking /nix/store/zdwpxl8p13m5ahyi4h612giwllsjbfj7-p11-kit-0.23.13-dev/bin/trust
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdwpxl8p13m5ahyi4h612giwllsjbfj7-p11-kit-0.23.13-dev/lib  /nix/store/zdwpxl8p13m5ahyi4h612giwllsjbfj7-p11-kit-0.23.13-dev/bin
patching script interpreter paths in /nix/store/zdwpxl8p13m5ahyi4h612giwllsjbfj7-p11-kit-0.23.13-dev
checking for references to /build in /nix/store/zdwpxl8p13m5ahyi4h612giwllsjbfj7-p11-kit-0.23.13-dev...
```
