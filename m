From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20180525 -> 20180609
Date: Fri, 15 Jun 2018 00:00:05 +0000
Message-ID: <42058.c397473174@nixpkgs.nixlore.dev>
In-Reply-To: <42058@nixpkgs.nixlore.dev>
References: <42058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42058#issuecomment-397473174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42058&attempt_id=18aa60bc-a83f-4d76-be13-a0293c3407a7)

Attempted: byacc

Partial log (click to expand)
```
/nix/store/hvp0nq8vbigbl57r7r3hnjvd1mjj4pbd-coreutils-8.29/bin/install -c -m 644 ./yacc.1 /nix/store/cam385rqy8zjxnhwznmjm0zf9aycwmj0-byacc-20180609/share/man/man1/`echo yacc.1| sed 's/1$//'|sed 's,x,x,'|sed 's/$/1/'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cam385rqy8zjxnhwznmjm0zf9aycwmj0-byacc-20180609
shrinking /nix/store/cam385rqy8zjxnhwznmjm0zf9aycwmj0-byacc-20180609/bin/yacc
gzipping man pages under /nix/store/cam385rqy8zjxnhwznmjm0zf9aycwmj0-byacc-20180609/share/man/
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cam385rqy8zjxnhwznmjm0zf9aycwmj0-byacc-20180609/bin
patching script interpreter paths in /nix/store/cam385rqy8zjxnhwznmjm0zf9aycwmj0-byacc-20180609
checking for references to /build in /nix/store/cam385rqy8zjxnhwznmjm0zf9aycwmj0-byacc-20180609...
/nix/store/cam385rqy8zjxnhwznmjm0zf9aycwmj0-byacc-20180609
```
