From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Fri, 30 Nov 2018 17:21:41 +0000
Message-ID: <50900.c443275606@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-443275606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=422f5d23-8f9e-4376-b507-fe9fffa219c4)

Attempted: snakemake

Partial log (click to expand)
```
/build/snakemake-5.2.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/agfr38kjxr5qvc8pj1ivbxp55cwqc8w5-python3.7-snakemake-5.2.2
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/agfr38kjxr5qvc8pj1ivbxp55cwqc8w5-python3.7-snakemake-5.2.2/lib  /nix/store/agfr38kjxr5qvc8pj1ivbxp55cwqc8w5-python3.7-snakemake-5.2.2/bin
patching script interpreter paths in /nix/store/agfr38kjxr5qvc8pj1ivbxp55cwqc8w5-python3.7-snakemake-5.2.2
checking for references to /build/ in /nix/store/agfr38kjxr5qvc8pj1ivbxp55cwqc8w5-python3.7-snakemake-5.2.2...
wrapping `/nix/store/agfr38kjxr5qvc8pj1ivbxp55cwqc8w5-python3.7-snakemake-5.2.2/bin/snakemake'...
wrapping `/nix/store/agfr38kjxr5qvc8pj1ivbxp55cwqc8w5-python3.7-snakemake-5.2.2/bin/snakemake-bash-completion'...
/nix/store/agfr38kjxr5qvc8pj1ivbxp55cwqc8w5-python3.7-snakemake-5.2.2
```
