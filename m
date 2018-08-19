From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Sun, 19 Aug 2018 14:51:52 +0000
Message-ID: <45015.c414132972@nixpkgs.nixlore.dev>
In-Reply-To: <45015@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#issuecomment-414132972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45015&attempt_id=a56e2ac1-47a2-4477-ab4c-1a4558044d9b)

Attempted: linbox

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jljsy1nd38xffi0601jw7h9smy4jhx27-linbox-1.5.2
shrinking /nix/store/jljsy1nd38xffi0601jw7h9smy4jhx27-linbox-1.5.2/lib/liblinbox.so.0.0.0
gzipping man pages under /nix/store/jljsy1nd38xffi0601jw7h9smy4jhx27-linbox-1.5.2/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jljsy1nd38xffi0601jw7h9smy4jhx27-linbox-1.5.2/lib  /nix/store/jljsy1nd38xffi0601jw7h9smy4jhx27-linbox-1.5.2/bin
patching script interpreter paths in /nix/store/jljsy1nd38xffi0601jw7h9smy4jhx27-linbox-1.5.2
/nix/store/jljsy1nd38xffi0601jw7h9smy4jhx27-linbox-1.5.2/bin/linbox-config: interpreter directive changed from " /bin/bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jljsy1nd38xffi0601jw7h9smy4jhx27-linbox-1.5.2...
```
