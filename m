From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexttextcat: 3.4.1 -> 3.4.5
Date: Tue, 27 Feb 2018 05:29:57 +0000
Message-ID: <35765.c368752404@nixpkgs.nixlore.dev>
In-Reply-To: <35765@nixpkgs.nixlore.dev>
References: <35765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35765#issuecomment-368752404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35765&attempt_id=4ad02838-3710-4c70-9812-5fccc0e3ae26)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 libexttextcat.pc '/nix/store/xhv2pjmqihz12d7fdzjqh0p0zkp1nav1-libexttextcat-3.4.5/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/xhv2pjmqihz12d7fdzjqh0p0zkp1nav1-libexttextcat-3.4.5/share/vala/vapi'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 libexttextcat.vapi '/nix/store/xhv2pjmqihz12d7fdzjqh0p0zkp1nav1-libexttextcat-3.4.5/share/vala/vapi'
make[2]: Leaving directory '/private/tmp/nix-build-libexttextcat-3.4.5.drv-0/libexttextcat-3.4.5'
make[1]: Leaving directory '/private/tmp/nix-build-libexttextcat-3.4.5.drv-0/libexttextcat-3.4.5'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xhv2pjmqihz12d7fdzjqh0p0zkp1nav1-libexttextcat-3.4.5/lib  /nix/store/xhv2pjmqihz12d7fdzjqh0p0zkp1nav1-libexttextcat-3.4.5/bin
patching script interpreter paths in /nix/store/xhv2pjmqihz12d7fdzjqh0p0zkp1nav1-libexttextcat-3.4.5
/nix/store/xhv2pjmqihz12d7fdzjqh0p0zkp1nav1-libexttextcat-3.4.5
```
