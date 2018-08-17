From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.2.3 -> 1.2.5
Date: Fri, 17 Aug 2018 11:08:00 +0000
Message-ID: <45239.c413832854@nixpkgs.nixlore.dev>
In-Reply-To: <45239@nixpkgs.nixlore.dev>
References: <45239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45239#issuecomment-413832854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45239&attempt_id=a3a4ba80-401e-4de7-b993-86fd0f4f3004)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3nkshbjn8sr8c48mdrj1dprpq22jh1dc-fwup-1.2.5
shrinking /nix/store/3nkshbjn8sr8c48mdrj1dprpq22jh1dc-fwup-1.2.5/bin/fwup
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3nkshbjn8sr8c48mdrj1dprpq22jh1dc-fwup-1.2.5/bin
patching script interpreter paths in /nix/store/3nkshbjn8sr8c48mdrj1dprpq22jh1dc-fwup-1.2.5
/nix/store/3nkshbjn8sr8c48mdrj1dprpq22jh1dc-fwup-1.2.5/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3nkshbjn8sr8c48mdrj1dprpq22jh1dc-fwup-1.2.5...
/nix/store/3nkshbjn8sr8c48mdrj1dprpq22jh1dc-fwup-1.2.5
```
