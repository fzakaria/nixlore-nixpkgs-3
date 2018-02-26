From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exempi: 2.4.2 -> 2.4.4
Date: Mon, 26 Feb 2018 07:06:47 +0000
Message-ID: <35638.c368408982@nixpkgs.nixlore.dev>
In-Reply-To: <35638@nixpkgs.nixlore.dev>
References: <35638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35638#issuecomment-368408982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35638&attempt_id=b5b82dcf-26c4-4ff4-a089-eaf1332d7b11)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0q30ag3qvbiaym624grxqzvnxj49ppr5-exempi-2.4.4
shrinking /nix/store/0q30ag3qvbiaym624grxqzvnxj49ppr5-exempi-2.4.4/bin/exempi
shrinking /nix/store/0q30ag3qvbiaym624grxqzvnxj49ppr5-exempi-2.4.4/lib/libexempi.so.3.4.4
gzipping man pages under /nix/store/0q30ag3qvbiaym624grxqzvnxj49ppr5-exempi-2.4.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0q30ag3qvbiaym624grxqzvnxj49ppr5-exempi-2.4.4/lib  /nix/store/0q30ag3qvbiaym624grxqzvnxj49ppr5-exempi-2.4.4/bin
patching script interpreter paths in /nix/store/0q30ag3qvbiaym624grxqzvnxj49ppr5-exempi-2.4.4
checking for references to /build in /nix/store/0q30ag3qvbiaym624grxqzvnxj49ppr5-exempi-2.4.4...
/nix/store/0q30ag3qvbiaym624grxqzvnxj49ppr5-exempi-2.4.4
```
