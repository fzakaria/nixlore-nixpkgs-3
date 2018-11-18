From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdfind: 1.3.5 -> 1.4.1
Date: Sun, 18 Nov 2018 09:11:55 +0000
Message-ID: <50564.c439678236@nixpkgs.nixlore.dev>
In-Reply-To: <50564@nixpkgs.nixlore.dev>
References: <50564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50564#issuecomment-439678236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50564&attempt_id=baac0a00-6032-49f1-a6f7-6bfbce81a27a)

Attempted: rdfind

Partial log (click to expand)
```
make[1]: Leaving directory '/build/rdfind-1.4.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f4jc1qmlsiwlf6pyw1hb14g3x0syb1hb-rdfind-1.4.1
shrinking /nix/store/f4jc1qmlsiwlf6pyw1hb14g3x0syb1hb-rdfind-1.4.1/bin/rdfind
gzipping man pages under /nix/store/f4jc1qmlsiwlf6pyw1hb14g3x0syb1hb-rdfind-1.4.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f4jc1qmlsiwlf6pyw1hb14g3x0syb1hb-rdfind-1.4.1/bin
patching script interpreter paths in /nix/store/f4jc1qmlsiwlf6pyw1hb14g3x0syb1hb-rdfind-1.4.1
checking for references to /build in /nix/store/f4jc1qmlsiwlf6pyw1hb14g3x0syb1hb-rdfind-1.4.1...
/nix/store/f4jc1qmlsiwlf6pyw1hb14g3x0syb1hb-rdfind-1.4.1
```
