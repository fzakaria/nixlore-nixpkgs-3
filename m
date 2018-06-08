From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.6 -> 0.4.8
Date: Fri, 08 Jun 2018 20:15:57 +0000
Message-ID: <41094.c395877814@nixpkgs.nixlore.dev>
In-Reply-To: <41094@nixpkgs.nixlore.dev>
References: <41094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41094#issuecomment-395877814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41094&attempt_id=2e12346b-2725-4d61-afff-487f197f0177)

Attempted: xidlehook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/acyf28yzzdgck1nls6c0dzy4midrnamg-xidlehook-0.4.8
shrinking /nix/store/acyf28yzzdgck1nls6c0dzy4midrnamg-xidlehook-0.4.8/bin/xidlehook
shrinking RPATHs of ELF executables and libraries in /nix/store/acyf28yzzdgck1nls6c0dzy4midrnamg-xidlehook-0.4.8
shrinking /nix/store/acyf28yzzdgck1nls6c0dzy4midrnamg-xidlehook-0.4.8/bin/xidlehook
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/acyf28yzzdgck1nls6c0dzy4midrnamg-xidlehook-0.4.8/bin
patching script interpreter paths in /nix/store/acyf28yzzdgck1nls6c0dzy4midrnamg-xidlehook-0.4.8
checking for references to /build in /nix/store/acyf28yzzdgck1nls6c0dzy4midrnamg-xidlehook-0.4.8...
warning: working around a Linux kernel bug by creating a hole of 1826816 bytes in ‘/nix/store/acyf28yzzdgck1nls6c0dzy4midrnamg-xidlehook-0.4.8/bin/xidlehook’
/nix/store/acyf28yzzdgck1nls6c0dzy4midrnamg-xidlehook-0.4.8
```
