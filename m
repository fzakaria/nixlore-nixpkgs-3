From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Sun, 16 Sep 2018 18:09:49 +0000
Message-ID: <46753.c421806271@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-421806271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=a88002c5-a04a-4d6d-a599-2c865330f5e0)

Attempted: openspin

Partial log (click to expand)
```
no check/test target in Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l2n7swbwnhgax16ysilw1wygfl13p2qr-openspin-2018-02-26
shrinking /nix/store/l2n7swbwnhgax16ysilw1wygfl13p2qr-openspin-2018-02-26/bin/openspin
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l2n7swbwnhgax16ysilw1wygfl13p2qr-openspin-2018-02-26/bin
patching script interpreter paths in /nix/store/l2n7swbwnhgax16ysilw1wygfl13p2qr-openspin-2018-02-26
checking for references to /build in /nix/store/l2n7swbwnhgax16ysilw1wygfl13p2qr-openspin-2018-02-26...
/nix/store/l2n7swbwnhgax16ysilw1wygfl13p2qr-openspin-2018-02-26
```
