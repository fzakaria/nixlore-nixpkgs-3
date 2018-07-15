From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs-tools: init at 20171221
Date: Sun, 15 Jul 2018 18:59:58 +0000
Message-ID: <43542.c405110785@nixpkgs.nixlore.dev>
In-Reply-To: <43542@nixpkgs.nixlore.dev>
References: <43542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43542#issuecomment-405110785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43542&attempt_id=13037ff4-7419-43ad-ae56-c448ef642d7f)

Attempted: mergerfs-tools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221/bin
patching script interpreter paths in /nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221
/nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221/bin/.mergerfs.mktrash-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221/bin/mergerfs.ctl: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221/bin/.mergerfs.dup-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221/bin/mergerfs.fsck: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221/bin/mergerfs.dedup: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221/bin/.mergerfs.balance-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221...
/nix/store/vqyhvg0k3fdad22q0167fwpxlyhqlf8q-mergerfs-tools-20171221
```
