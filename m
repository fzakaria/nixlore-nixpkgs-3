From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdfind: 1.3.5 -> 1.4.1
Date: Sun, 18 Nov 2018 09:12:12 +0000
Message-ID: <50564.c439678260@nixpkgs.nixlore.dev>
In-Reply-To: <50564@nixpkgs.nixlore.dev>
References: <50564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50564#issuecomment-439678260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50564&attempt_id=1da32f5f-1b16-4ae1-bfe9-7acca1d2fb59)

Attempted: rdfind

Partial log (click to expand)
```
make[1]: Leaving directory '/build/rdfind-1.4.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ggn9yj1gpw85h9w1jvawnr3i0wfchrp3-rdfind-1.4.1
shrinking /nix/store/ggn9yj1gpw85h9w1jvawnr3i0wfchrp3-rdfind-1.4.1/bin/rdfind
gzipping man pages under /nix/store/ggn9yj1gpw85h9w1jvawnr3i0wfchrp3-rdfind-1.4.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggn9yj1gpw85h9w1jvawnr3i0wfchrp3-rdfind-1.4.1/bin
patching script interpreter paths in /nix/store/ggn9yj1gpw85h9w1jvawnr3i0wfchrp3-rdfind-1.4.1
checking for references to /build in /nix/store/ggn9yj1gpw85h9w1jvawnr3i0wfchrp3-rdfind-1.4.1...
/nix/store/ggn9yj1gpw85h9w1jvawnr3i0wfchrp3-rdfind-1.4.1
```
