From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fldigi: 4.0.17 -> 4.0.18
Date: Fri, 17 Aug 2018 11:13:57 +0000
Message-ID: <45236.c413834032@nixpkgs.nixlore.dev>
In-Reply-To: <45236@nixpkgs.nixlore.dev>
References: <45236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45236#issuecomment-413834032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45236&attempt_id=ee022c53-1b99-4710-a8a9-49fd1ec57ffe)

Attempted: fldigi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/90ll3ysmhy0r7cm8lyfwp2ij7g4m6nhb-fldigi-4.0.18
shrinking /nix/store/90ll3ysmhy0r7cm8lyfwp2ij7g4m6nhb-fldigi-4.0.18/bin/flarq
shrinking /nix/store/90ll3ysmhy0r7cm8lyfwp2ij7g4m6nhb-fldigi-4.0.18/bin/fldigi
gzipping man pages under /nix/store/90ll3ysmhy0r7cm8lyfwp2ij7g4m6nhb-fldigi-4.0.18/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/90ll3ysmhy0r7cm8lyfwp2ij7g4m6nhb-fldigi-4.0.18/bin
patching script interpreter paths in /nix/store/90ll3ysmhy0r7cm8lyfwp2ij7g4m6nhb-fldigi-4.0.18
checking for references to /build in /nix/store/90ll3ysmhy0r7cm8lyfwp2ij7g4m6nhb-fldigi-4.0.18...
/nix/store/90ll3ysmhy0r7cm8lyfwp2ij7g4m6nhb-fldigi-4.0.18
```
