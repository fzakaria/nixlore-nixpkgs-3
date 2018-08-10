From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: 0.21.0 -> 0.22.1
Date: Fri, 10 Aug 2018 06:50:46 +0000
Message-ID: <44858.c411992338@nixpkgs.nixlore.dev>
In-Reply-To: <44858@nixpkgs.nixlore.dev>
References: <44858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44858#issuecomment-411992338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44858&attempt_id=c2e7d4b6-f335-4528-8180-36eeaf130bd7)

Attempted: sysdig

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2254zwhj2zgh4m65ld64cvk3yi6m19ji-sysdig-0.22.1
shrinking /nix/store/2254zwhj2zgh4m65ld64cvk3yi6m19ji-sysdig-0.22.1/bin/csysdig
shrinking /nix/store/2254zwhj2zgh4m65ld64cvk3yi6m19ji-sysdig-0.22.1/bin/sysdig
gzipping man pages under /nix/store/2254zwhj2zgh4m65ld64cvk3yi6m19ji-sysdig-0.22.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2254zwhj2zgh4m65ld64cvk3yi6m19ji-sysdig-0.22.1/bin
patching script interpreter paths in /nix/store/2254zwhj2zgh4m65ld64cvk3yi6m19ji-sysdig-0.22.1
/nix/store/2254zwhj2zgh4m65ld64cvk3yi6m19ji-sysdig-0.22.1/bin/sysdig-probe-loader: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2254zwhj2zgh4m65ld64cvk3yi6m19ji-sysdig-0.22.1...
/nix/store/2254zwhj2zgh4m65ld64cvk3yi6m19ji-sysdig-0.22.1
```
