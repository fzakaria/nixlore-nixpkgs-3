From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: 1.1.13 -> 1.1.14
Date: Tue, 27 Feb 2018 05:52:01 +0000
Message-ID: <35791.c368755856@nixpkgs.nixlore.dev>
In-Reply-To: <35791@nixpkgs.nixlore.dev>
References: <35791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35791#issuecomment-368755856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35791&attempt_id=a58cfe61-a061-44f3-8394-ca24312542d3)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9qyj0dsf5anmk9647fad0577bfrr03in-libmtp-1.1.14-dev/lib
patching script interpreter paths in /nix/store/9qyj0dsf5anmk9647fad0577bfrr03in-libmtp-1.1.14-dev
checking for references to /build in /nix/store/9qyj0dsf5anmk9647fad0577bfrr03in-libmtp-1.1.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/zp37dfmxp87x5pdra9lx93l81lbihp0i-libmtp-1.1.14
shrinking /nix/store/zp37dfmxp87x5pdra9lx93l81lbihp0i-libmtp-1.1.14/lib/libmtp.so.9.3.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zp37dfmxp87x5pdra9lx93l81lbihp0i-libmtp-1.1.14/lib
patching script interpreter paths in /nix/store/zp37dfmxp87x5pdra9lx93l81lbihp0i-libmtp-1.1.14
checking for references to /build in /nix/store/zp37dfmxp87x5pdra9lx93l81lbihp0i-libmtp-1.1.14...
/nix/store/77g5qv65sikjjc1xgcw9977i6pqmp32s-libmtp-1.1.14-bin
```
