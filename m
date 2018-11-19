From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 2.0.8 -> 2.1.6; parity-beta: 2.1.3 -> 2.2.1
Date: Mon, 19 Nov 2018 11:20:09 +0000
Message-ID: <50704.c439859472@nixpkgs.nixlore.dev>
In-Reply-To: <50704@nixpkgs.nixlore.dev>
References: <50704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50704#issuecomment-439859472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50704&attempt_id=f3084a0f-8335-4f19-9fd2-dfe62d34de44)

Attempted: parity

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 16m 23s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7fawfpqd3xdi5ym45r9gq7bnc5cpr09d-parity-2.1.6
shrinking /nix/store/7fawfpqd3xdi5ym45r9gq7bnc5cpr09d-parity-2.1.6/bin/parity
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7fawfpqd3xdi5ym45r9gq7bnc5cpr09d-parity-2.1.6/bin
patching script interpreter paths in /nix/store/7fawfpqd3xdi5ym45r9gq7bnc5cpr09d-parity-2.1.6
checking for references to /build in /nix/store/7fawfpqd3xdi5ym45r9gq7bnc5cpr09d-parity-2.1.6...
/nix/store/7fawfpqd3xdi5ym45r9gq7bnc5cpr09d-parity-2.1.6
```
