From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidsoap: 1.1.1 -> 1.3.4
Date: Wed, 10 Oct 2018 20:35:28 +0000
Message-ID: <48038.c428721653@nixpkgs.nixlore.dev>
In-Reply-To: <48038@nixpkgs.nixlore.dev>
References: <48038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48038#issuecomment-428721653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48038&attempt_id=c424ab44-a6b4-49a4-af93-627a4bbf1f91)

Attempted: liquidsoap

Partial log (click to expand)
```
make[1]: Leaving directory '/build/liquidsoap-1.3.4-full/liquidsoap-1.3.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/662rrma3jdhg631qmkrg0bnrrs2ixfz5-liquidsoap-full-1.3.4
shrinking /nix/store/662rrma3jdhg631qmkrg0bnrrs2ixfz5-liquidsoap-full-1.3.4/bin/liquidsoap
gzipping man pages under /nix/store/662rrma3jdhg631qmkrg0bnrrs2ixfz5-liquidsoap-full-1.3.4/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/662rrma3jdhg631qmkrg0bnrrs2ixfz5-liquidsoap-full-1.3.4/lib  /nix/store/662rrma3jdhg631qmkrg0bnrrs2ixfz5-liquidsoap-full-1.3.4/bin
patching script interpreter paths in /nix/store/662rrma3jdhg631qmkrg0bnrrs2ixfz5-liquidsoap-full-1.3.4
checking for references to /build in /nix/store/662rrma3jdhg631qmkrg0bnrrs2ixfz5-liquidsoap-full-1.3.4...
/nix/store/662rrma3jdhg631qmkrg0bnrrs2ixfz5-liquidsoap-full-1.3.4
```
