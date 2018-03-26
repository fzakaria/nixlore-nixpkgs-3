From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: -Wno-error
Date: Mon, 26 Mar 2018 20:38:16 +0000
Message-ID: <37891.c376303669@nixpkgs.nixlore.dev>
In-Reply-To: <37891@nixpkgs.nixlore.dev>
References: <37891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37891#issuecomment-376303669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37891&attempt_id=ac30741b-59e2-4a62-b48f-0e468626ef24)

Attempted: usbredir

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/y2p3fqsd4dnl23iq3z36yanysr871j4k-usbredir-0.7.1/lib  /nix/store/y2p3fqsd4dnl23iq3z36yanysr871j4k-usbredir-0.7.1/sbin
patching script interpreter paths in /nix/store/y2p3fqsd4dnl23iq3z36yanysr871j4k-usbredir-0.7.1
checking for references to /build in /nix/store/y2p3fqsd4dnl23iq3z36yanysr871j4k-usbredir-0.7.1...
moving /nix/store/y2p3fqsd4dnl23iq3z36yanysr871j4k-usbredir-0.7.1/sbin/* to /nix/store/y2p3fqsd4dnl23iq3z36yanysr871j4k-usbredir-0.7.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/xgl6z128yp17q7h4vsq6y4r2pa9vxjnb-usbredir-0.7.1-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xgl6z128yp17q7h4vsq6y4r2pa9vxjnb-usbredir-0.7.1-dev/lib
patching script interpreter paths in /nix/store/xgl6z128yp17q7h4vsq6y4r2pa9vxjnb-usbredir-0.7.1-dev
checking for references to /build in /nix/store/xgl6z128yp17q7h4vsq6y4r2pa9vxjnb-usbredir-0.7.1-dev...
/nix/store/y2p3fqsd4dnl23iq3z36yanysr871j4k-usbredir-0.7.1
```
