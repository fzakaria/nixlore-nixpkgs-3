From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.11.3 -> 1.12.0
Date: Fri, 21 Sep 2018 13:29:00 +0000
Message-ID: <47119.c423531095@nixpkgs.nixlore.dev>
In-Reply-To: <47119@nixpkgs.nixlore.dev>
References: <47119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47119#issuecomment-423531095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47119&attempt_id=47669b7e-bb57-4aff-af2f-ab03e6827e6b)

Attempted: libinput

Partial log (click to expand)
```
/nix/store/ah16sm3zkg0np10gs13k5kj3sgj57kw1-libinput-1.12.0/libexec/libinput/libinput-measure-touchpad-pressure: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/ah16sm3zkg0np10gs13k5kj3sgj57kw1-libinput-1.12.0/libexec/libinput/libinput-measure-touchpad-tap: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/ah16sm3zkg0np10gs13k5kj3sgj57kw1-libinput-1.12.0/libexec/libinput/libinput-measure-fuzz: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/ah16sm3zkg0np10gs13k5kj3sgj57kw1-libinput-1.12.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/ai2gizk6kgwwz1r32icq9nbr7l7z5zm6-libinput-1.12.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ai2gizk6kgwwz1r32icq9nbr7l7z5zm6-libinput-1.12.0-dev/lib
patching script interpreter paths in /nix/store/ai2gizk6kgwwz1r32icq9nbr7l7z5zm6-libinput-1.12.0-dev
checking for references to /build in /nix/store/ai2gizk6kgwwz1r32icq9nbr7l7z5zm6-libinput-1.12.0-dev...
/nix/store/ah16sm3zkg0np10gs13k5kj3sgj57kw1-libinput-1.12.0
```
