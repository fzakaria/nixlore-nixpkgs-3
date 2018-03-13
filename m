From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libs3: 2015-04-23 -> 2017-06-01, fix build
Date: Tue, 13 Mar 2018 22:56:08 +0000
Message-ID: <36939.c372846611@nixpkgs.nixlore.dev>
In-Reply-To: <36939@nixpkgs.nixlore.dev>
References: <36939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36939#issuecomment-372846611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36939&attempt_id=1a1d9390-0e80-40c0-b306-c9583309ac58)

Attempted: libs3

Partial log (click to expand)
```
install: WARNING: ignoring --strip-program option as -s option was not specified
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5fw9lfzkdjizvgkqz6y42fmx19kq7w15-libs3-2017-06-01
shrinking /nix/store/5fw9lfzkdjizvgkqz6y42fmx19kq7w15-libs3-2017-06-01/bin/s3
shrinking /nix/store/5fw9lfzkdjizvgkqz6y42fmx19kq7w15-libs3-2017-06-01/lib/libs3.so.4.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5fw9lfzkdjizvgkqz6y42fmx19kq7w15-libs3-2017-06-01/lib  /nix/store/5fw9lfzkdjizvgkqz6y42fmx19kq7w15-libs3-2017-06-01/bin
patching script interpreter paths in /nix/store/5fw9lfzkdjizvgkqz6y42fmx19kq7w15-libs3-2017-06-01
checking for references to /build in /nix/store/5fw9lfzkdjizvgkqz6y42fmx19kq7w15-libs3-2017-06-01...
/nix/store/5fw9lfzkdjizvgkqz6y42fmx19kq7w15-libs3-2017-06-01
```
