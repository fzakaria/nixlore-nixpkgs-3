From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 0.30.0 -> 0.31.0
Date: Tue, 20 Mar 2018 11:25:35 +0000
Message-ID: <37433.c374563392@nixpkgs.nixlore.dev>
In-Reply-To: <37433@nixpkgs.nixlore.dev>
References: <37433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37433#issuecomment-374563392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37433&attempt_id=fd86f542-0b8e-44f9-8b13-8e4e70f31ef4)

Attempted: gparted

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0
shrinking /nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0/sbin/.gpartedbin-wrapped
gzipping man pages under /nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0/bin  /nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0/sbin
patching script interpreter paths in /nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0
/nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0/bin/.gparted-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0...
moving /nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0/sbin/* to /nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0/bin
/nix/store/arsqp2kzg5c2jcqfzxj88gmnajlpxifv-gparted-0.31.0
```
