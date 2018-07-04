From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-user-share: 1.20.0 -> 1.20.1
Date: Wed, 04 Jul 2018 04:59:48 +0000
Message-ID: <42981.c402363387@nixpkgs.nixlore.dev>
In-Reply-To: <42981@nixpkgs.nixlore.dev>
References: <42981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42981#issuecomment-402363387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42981&attempt_id=6561bb35-ea9c-46ac-a83b-97df1e49a205)

Attempted: mate.mate-user-share

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1
shrinking /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1/lib/caja/extensions-2.0/libcaja-user-share.so
shrinking /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1/libexec/.mate-user-share-wrapped
shrinking /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1/bin/.mate-file-share-properties-wrapped
gzipping man pages under /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1/lib  /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1/libexec  /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1/bin
patching script interpreter paths in /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1
checking for references to /build in /nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1...
/nix/store/9jyw2g1msbn6xp027qym4s89cnc0hqzg-mate-user-share-1.20.1
```
