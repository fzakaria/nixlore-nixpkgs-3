From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: disable SSE2 extension
Date: Sun, 18 Nov 2018 01:37:15 +0000
Message-ID: <50536.c439660716@nixpkgs.nixlore.dev>
In-Reply-To: <50536@nixpkgs.nixlore.dev>
References: <50536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50536#issuecomment-439660716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50536&attempt_id=c71d8066-e3e6-41ff-8c02-8a1208d9e25f)

Attempted: xercesc

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/8z88gv1ahyhpzji7pkpqcvnjlrk6500p-xerces-c-3.2.2/lib/pkgconfig'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 xerces-c.pc '/nix/store/8z88gv1ahyhpzji7pkpqcvnjlrk6500p-xerces-c-3.2.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-xerces-c-3.2.2.drv-0/xerces-c-3.2.2'
make[1]: Leaving directory '/private/tmp/nix-build-xerces-c-3.2.2.drv-0/xerces-c-3.2.2'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8z88gv1ahyhpzji7pkpqcvnjlrk6500p-xerces-c-3.2.2/lib  /nix/store/8z88gv1ahyhpzji7pkpqcvnjlrk6500p-xerces-c-3.2.2/bin
patching script interpreter paths in /nix/store/8z88gv1ahyhpzji7pkpqcvnjlrk6500p-xerces-c-3.2.2
/nix/store/8z88gv1ahyhpzji7pkpqcvnjlrk6500p-xerces-c-3.2.2
```
