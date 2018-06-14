From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable using klaus with uwsgi
Date: Thu, 14 Jun 2018 06:27:42 +0000
Message-ID: <41968.c397185582@nixpkgs.nixlore.dev>
In-Reply-To: <41968@nixpkgs.nixlore.dev>
References: <41968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41968#issuecomment-397185582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41968&attempt_id=bafb272d-9063-4a30-adc2-e3d1d28b458f)

Attempted: klaus

Partial log (click to expand)
```
Successfully installed klaus-1.2.2
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0fldca4rb1g1dgzwlli2pbxjk1az06z5-python2.7-klaus-1.2.2
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0fldca4rb1g1dgzwlli2pbxjk1az06z5-python2.7-klaus-1.2.2/lib  /nix/store/0fldca4rb1g1dgzwlli2pbxjk1az06z5-python2.7-klaus-1.2.2/bin
patching script interpreter paths in /nix/store/0fldca4rb1g1dgzwlli2pbxjk1az06z5-python2.7-klaus-1.2.2
checking for references to /build in /nix/store/0fldca4rb1g1dgzwlli2pbxjk1az06z5-python2.7-klaus-1.2.2...
wrapping `/nix/store/0fldca4rb1g1dgzwlli2pbxjk1az06z5-python2.7-klaus-1.2.2/bin/klaus'...
/nix/store/0fldca4rb1g1dgzwlli2pbxjk1az06z5-python2.7-klaus-1.2.2
```
