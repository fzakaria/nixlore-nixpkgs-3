From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20170709 -> 20180129
Date: Wed, 14 Mar 2018 21:27:42 +0000
Message-ID: <37025.c373180691@nixpkgs.nixlore.dev>
In-Reply-To: <37025@nixpkgs.nixlore.dev>
References: <37025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37025#issuecomment-373180691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37025&attempt_id=a2405054-e64c-45ca-8bcd-394cf994b995)

Attempted: libdwarf, dwarfdump

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fingpxc22ka5qcx9v7bfkbf003f9np4c-dwarfdump-20180129
shrinking /nix/store/fingpxc22ka5qcx9v7bfkbf003f9np4c-dwarfdump-20180129/bin/dwarfdump
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fingpxc22ka5qcx9v7bfkbf003f9np4c-dwarfdump-20180129/bin 
patching script interpreter paths in /nix/store/fingpxc22ka5qcx9v7bfkbf003f9np4c-dwarfdump-20180129
checking for references to /tmp/nix-build-dwarfdump-20180129.drv-0 in /nix/store/fingpxc22ka5qcx9v7bfkbf003f9np4c-dwarfdump-20180129...
/nix/store/23437y6s20qdgdr5vqbwk94dizqibwni-libdwarf-20180129
/nix/store/fingpxc22ka5qcx9v7bfkbf003f9np4c-dwarfdump-20180129
```
