From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssdeep: 2.13 -> 2.14.1
Date: Thu, 16 Aug 2018 13:12:47 +0000
Message-ID: <45114.c413540575@nixpkgs.nixlore.dev>
In-Reply-To: <45114@nixpkgs.nixlore.dev>
References: <45114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45114#issuecomment-413540575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45114&attempt_id=61acac1e-bb69-46a5-8b01-b5e7a7b2646d)

Attempted: ssdeep

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/win1ian0vzjssll7yiap6wbcrcnm4cc3-ssdeep-2.14.1
shrinking /nix/store/win1ian0vzjssll7yiap6wbcrcnm4cc3-ssdeep-2.14.1/bin/ssdeep
shrinking /nix/store/win1ian0vzjssll7yiap6wbcrcnm4cc3-ssdeep-2.14.1/lib/libfuzzy.so.2.1.0
gzipping man pages under /nix/store/win1ian0vzjssll7yiap6wbcrcnm4cc3-ssdeep-2.14.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/win1ian0vzjssll7yiap6wbcrcnm4cc3-ssdeep-2.14.1/lib  /nix/store/win1ian0vzjssll7yiap6wbcrcnm4cc3-ssdeep-2.14.1/bin
patching script interpreter paths in /nix/store/win1ian0vzjssll7yiap6wbcrcnm4cc3-ssdeep-2.14.1
checking for references to /build in /nix/store/win1ian0vzjssll7yiap6wbcrcnm4cc3-ssdeep-2.14.1...
/nix/store/win1ian0vzjssll7yiap6wbcrcnm4cc3-ssdeep-2.14.1
```
