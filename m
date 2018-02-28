From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msilbc: 2.0.3 -> 2.1.2
Date: Wed, 28 Feb 2018 06:56:59 +0000
Message-ID: <35907.c369140298@nixpkgs.nixlore.dev>
In-Reply-To: <35907@nixpkgs.nixlore.dev>
References: <35907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35907#issuecomment-369140298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35907&attempt_id=9ec606ed-0340-4cb3-8120-b9d70f4d0af9)

Partial log (click to expand)
```
----------------------------------------------------------------------
make[1]: Leaving directory '/build/msilbc-2.1.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pjsd5fs4wxac26vya51lplhljc7j2skm-msilbc-2.1.2
shrinking /nix/store/pjsd5fs4wxac26vya51lplhljc7j2skm-msilbc-2.1.2/lib/mediastreamer/plugins/libmsilbc.so.0.0.0
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pjsd5fs4wxac26vya51lplhljc7j2skm-msilbc-2.1.2/lib
patching script interpreter paths in /nix/store/pjsd5fs4wxac26vya51lplhljc7j2skm-msilbc-2.1.2
checking for references to /build in /nix/store/pjsd5fs4wxac26vya51lplhljc7j2skm-msilbc-2.1.2...
/nix/store/pjsd5fs4wxac26vya51lplhljc7j2skm-msilbc-2.1.2
```
