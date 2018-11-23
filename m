From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 2.0 -> 2.1
Date: Fri, 23 Nov 2018 23:16:04 +0000
Message-ID: <50968.c441328607@nixpkgs.nixlore.dev>
In-Reply-To: <50968@nixpkgs.nixlore.dev>
References: <50968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50968#issuecomment-441328607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50968&attempt_id=4e441c01-7adb-4fc6-9014-6ec850b6050e)

Attempted: nnn

Partial log (click to expand)
```
install -m 0644 nnn.1 /nix/store/vvnai5baxqacdczikkm43vndcfy76k3s-nnn-2.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vvnai5baxqacdczikkm43vndcfy76k3s-nnn-2.1
shrinking /nix/store/vvnai5baxqacdczikkm43vndcfy76k3s-nnn-2.1/bin/nnn
gzipping man pages under /nix/store/vvnai5baxqacdczikkm43vndcfy76k3s-nnn-2.1/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vvnai5baxqacdczikkm43vndcfy76k3s-nnn-2.1/bin
patching script interpreter paths in /nix/store/vvnai5baxqacdczikkm43vndcfy76k3s-nnn-2.1
checking for references to /build in /nix/store/vvnai5baxqacdczikkm43vndcfy76k3s-nnn-2.1...
/nix/store/vvnai5baxqacdczikkm43vndcfy76k3s-nnn-2.1
```
