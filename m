From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-user-guide: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 05:50:43 +0000
Message-ID: <43173.c403264464@nixpkgs.nixlore.dev>
In-Reply-To: <43173@nixpkgs.nixlore.dev>
References: <43173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43173#issuecomment-403264464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43173&attempt_id=db8eecab-c8b7-4769-9f05-191ec745ab67)

Attempted: mate.mate-user-guide

Partial log (click to expand)
```
 /nix/store/kzkid23xcd26f19yh2kxi7v19m3ra315-coreutils-8.29/bin/mkdir -p '/nix/store/zm13v4pcgjc3lry3m7d0nvz1l300qqay-mate-user-guide-1.21.0/share/applications'
 /nix/store/kzkid23xcd26f19yh2kxi7v19m3ra315-coreutils-8.29/bin/install -c -m 644 mate-user-guide.desktop '/nix/store/zm13v4pcgjc3lry3m7d0nvz1l300qqay-mate-user-guide-1.21.0/share/applications'
make[2]: Leaving directory '/build/mate-user-guide-1.21.0'
make[1]: Leaving directory '/build/mate-user-guide-1.21.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zm13v4pcgjc3lry3m7d0nvz1l300qqay-mate-user-guide-1.21.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zm13v4pcgjc3lry3m7d0nvz1l300qqay-mate-user-guide-1.21.0
checking for references to /build in /nix/store/zm13v4pcgjc3lry3m7d0nvz1l300qqay-mate-user-guide-1.21.0...
/nix/store/zm13v4pcgjc3lry3m7d0nvz1l300qqay-mate-user-guide-1.21.0
```
