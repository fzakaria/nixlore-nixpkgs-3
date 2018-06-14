From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.10.3 -> 1.11.0
Date: Thu, 14 Jun 2018 11:31:00 +0000
Message-ID: <41996.c397262697@nixpkgs.nixlore.dev>
In-Reply-To: <41996@nixpkgs.nixlore.dev>
References: <41996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41996#issuecomment-397262697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41996&attempt_id=02efb7c8-52a5-42f1-a07d-026be166a108)

Attempted: libinput

Partial log (click to expand)
```
/nix/store/9zwm647j43m8gnnsy93y1v2p3zdv3r9y-libinput-1.11.0/libexec/libinput/libinput-measure-touchpad-pressure: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/bin/python3"
/nix/store/9zwm647j43m8gnnsy93y1v2p3zdv3r9y-libinput-1.11.0/libexec/libinput/libinput-measure-touch-size: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/bin/python3"
/nix/store/9zwm647j43m8gnnsy93y1v2p3zdv3r9y-libinput-1.11.0/libexec/libinput/libinput-measure-fuzz: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/9zwm647j43m8gnnsy93y1v2p3zdv3r9y-libinput-1.11.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/g0r2fg7mq9m13q0ma9lvcgi72nnmq88q-libinput-1.11.0-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g0r2fg7mq9m13q0ma9lvcgi72nnmq88q-libinput-1.11.0-dev/lib
patching script interpreter paths in /nix/store/g0r2fg7mq9m13q0ma9lvcgi72nnmq88q-libinput-1.11.0-dev
checking for references to /build in /nix/store/g0r2fg7mq9m13q0ma9lvcgi72nnmq88q-libinput-1.11.0-dev...
/nix/store/9zwm647j43m8gnnsy93y1v2p3zdv3r9y-libinput-1.11.0
```
