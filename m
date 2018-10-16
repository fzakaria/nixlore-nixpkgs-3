From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180906 -> 20181009
Date: Tue, 16 Oct 2018 07:10:46 +0000
Message-ID: <48530.c430126174@nixpkgs.nixlore.dev>
In-Reply-To: <48530@nixpkgs.nixlore.dev>
References: <48530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48530#issuecomment-430126174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48530&attempt_id=69598a8b-d64d-49f5-ba0a-5f00eac24e12)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/97w5vdws628qd6bhwkzszg1jwzr62p9f-chirp-daily-20181009
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/97w5vdws628qd6bhwkzszg1jwzr62p9f-chirp-daily-20181009/bin
patching script interpreter paths in /nix/store/97w5vdws628qd6bhwkzszg1jwzr62p9f-chirp-daily-20181009
/nix/store/97w5vdws628qd6bhwkzszg1jwzr62p9f-chirp-daily-20181009/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python"
/nix/store/97w5vdws628qd6bhwkzszg1jwzr62p9f-chirp-daily-20181009/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/97w5vdws628qd6bhwkzszg1jwzr62p9f-chirp-daily-20181009...
/nix/store/97w5vdws628qd6bhwkzszg1jwzr62p9f-chirp-daily-20181009
```
