From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.2 -> 1.4.4
Date: Mon, 12 Feb 2018 20:23:04 +0000
Message-ID: <34899.c365050182@nixpkgs.nixlore.dev>
In-Reply-To: <34899@nixpkgs.nixlore.dev>
References: <34899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34899#issuecomment-365050182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34899&attempt_id=cb4213cc-ec8e-487c-9292-221b6e233fa8)

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/zm6pkhrgsyif206n1g56n7mykfvninnj-catfish-1.4.4/bin/catfish
shrinking RPATHs of ELF executables and libraries in /nix/store/zm6pkhrgsyif206n1g56n7mykfvninnj-catfish-1.4.4
gzipping man pages under /nix/store/zm6pkhrgsyif206n1g56n7mykfvninnj-catfish-1.4.4/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zm6pkhrgsyif206n1g56n7mykfvninnj-catfish-1.4.4/lib  /nix/store/zm6pkhrgsyif206n1g56n7mykfvninnj-catfish-1.4.4/bin 
patching script interpreter paths in /nix/store/zm6pkhrgsyif206n1g56n7mykfvninnj-catfish-1.4.4
checking for references to /tmp/nix-build-catfish-1.4.4.drv-0 in /nix/store/zm6pkhrgsyif206n1g56n7mykfvninnj-catfish-1.4.4...
/nix/store/zm6pkhrgsyif206n1g56n7mykfvninnj-catfish-1.4.4
wrapping `/nix/store/zm6pkhrgsyif206n1g56n7mykfvninnj-catfish-1.4.4/bin/.catfish-wrapped'...
```
