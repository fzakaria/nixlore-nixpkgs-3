From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yokadi: init at 1.1.1
Date: Tue, 13 Feb 2018 08:41:32 +0000
Message-ID: <34900.c365188780@nixpkgs.nixlore.dev>
In-Reply-To: <34900@nixpkgs.nixlore.dev>
References: <34900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34900#issuecomment-365188780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34900&attempt_id=1f3066a3-1fbf-43a5-b6c5-0bc5a94c0b96)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yfvkmfb8dimfq9chcsrysb8glbz7842p-yokadi-1.1.1
gzipping man pages under /nix/store/yfvkmfb8dimfq9chcsrysb8glbz7842p-yokadi-1.1.1/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yfvkmfb8dimfq9chcsrysb8glbz7842p-yokadi-1.1.1/lib  /nix/store/yfvkmfb8dimfq9chcsrysb8glbz7842p-yokadi-1.1.1/bin 
patching script interpreter paths in /nix/store/yfvkmfb8dimfq9chcsrysb8glbz7842p-yokadi-1.1.1
checking for references to /tmp/nix-build-yokadi-1.1.1.drv-0 in /nix/store/yfvkmfb8dimfq9chcsrysb8glbz7842p-yokadi-1.1.1...
wrapping `/nix/store/yfvkmfb8dimfq9chcsrysb8glbz7842p-yokadi-1.1.1/bin/yokadid'...
wrapping `/nix/store/yfvkmfb8dimfq9chcsrysb8glbz7842p-yokadi-1.1.1/bin/yokadi'...
/nix/store/yfvkmfb8dimfq9chcsrysb8glbz7842p-yokadi-1.1.1
```
