From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigrokdecode: 0.5.1 -> 0.5.2
Date: Thu, 20 Sep 2018 15:56:01 +0000
Message-ID: <47001.c423236779@nixpkgs.nixlore.dev>
In-Reply-To: <47001@nixpkgs.nixlore.dev>
References: <47001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47001#issuecomment-423236779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47001&attempt_id=c8ff3937-fff0-48e0-a792-8178953bee92)

Attempted: libsigrokdecode

Partial log (click to expand)
```
plugtrx sdcard srdhelper
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9haigxdby5lnsqvb95kwxd2c1nhj538a-libsigrokdecode-0.5.2
shrinking /nix/store/9haigxdby5lnsqvb95kwxd2c1nhj538a-libsigrokdecode-0.5.2/lib/libsigrokdecode.so.4.2.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9haigxdby5lnsqvb95kwxd2c1nhj538a-libsigrokdecode-0.5.2/lib
patching script interpreter paths in /nix/store/9haigxdby5lnsqvb95kwxd2c1nhj538a-libsigrokdecode-0.5.2
checking for references to /build in /nix/store/9haigxdby5lnsqvb95kwxd2c1nhj538a-libsigrokdecode-0.5.2...
/nix/store/9haigxdby5lnsqvb95kwxd2c1nhj538a-libsigrokdecode-0.5.2
```
