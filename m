From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 11:57:16 +0000
Message-ID: <34642.c363400969@nixpkgs.nixlore.dev>
In-Reply-To: <34642@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#issuecomment-363400969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34642&attempt_id=b94e7deb-5e3b-4914-add3-198fc62dc10e)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g3m1xicpgibmggzz90si1f2w994sw18f-python3.6-IPy-0.83
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g3m1xicpgibmggzz90si1f2w994sw18f-python3.6-IPy-0.83/lib
patching script interpreter paths in /nix/store/g3m1xicpgibmggzz90si1f2w994sw18f-python3.6-IPy-0.83
checking for references to /build in /nix/store/g3m1xicpgibmggzz90si1f2w994sw18f-python3.6-IPy-0.83...
running install tests
make: Nothing to be done for 'test'.
make: Nothing to be done for '/nix/store/g3m1xicpgibmggzz90si1f2w994sw18f-python3.6-IPy-0.83'.
/nix/store/3zfxf3fhlpk531140g3lmvix1w7ryspd-python2.7-IPy-0.83
/nix/store/g3m1xicpgibmggzz90si1f2w994sw18f-python3.6-IPy-0.83
```
