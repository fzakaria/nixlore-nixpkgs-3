From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20171011 -> 20180318
Date: Mon, 26 Mar 2018 01:35:40 +0000
Message-ID: <37830.c376022418@nixpkgs.nixlore.dev>
In-Reply-To: <37830@nixpkgs.nixlore.dev>
References: <37830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37830#issuecomment-376022418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37830&attempt_id=c750d1ba-4170-4bd1-ba28-f0fc1c66840d)

Attempted: mbuffer

Partial log (click to expand)
```
/nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 mbuffer.1 /nix/store/bw00cvvj36sl0smrkgrb59a47s9j2dzr-mbuffer-20180318/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bw00cvvj36sl0smrkgrb59a47s9j2dzr-mbuffer-20180318
shrinking /nix/store/bw00cvvj36sl0smrkgrb59a47s9j2dzr-mbuffer-20180318/bin/mbuffer
gzipping man pages under /nix/store/bw00cvvj36sl0smrkgrb59a47s9j2dzr-mbuffer-20180318/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bw00cvvj36sl0smrkgrb59a47s9j2dzr-mbuffer-20180318/bin
patching script interpreter paths in /nix/store/bw00cvvj36sl0smrkgrb59a47s9j2dzr-mbuffer-20180318
checking for references to /build in /nix/store/bw00cvvj36sl0smrkgrb59a47s9j2dzr-mbuffer-20180318...
/nix/store/bw00cvvj36sl0smrkgrb59a47s9j2dzr-mbuffer-20180318
```
