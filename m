From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.28.1 -> 3.29.2
Date: Fri, 09 Nov 2018 17:08:40 +0000
Message-ID: <50035.c437427049@nixpkgs.nixlore.dev>
In-Reply-To: <50035@nixpkgs.nixlore.dev>
References: <50035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50035#issuecomment-437427049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50035&attempt_id=af0e32f7-7653-4c29-be7e-e8524cf19008)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.29.2
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mnwn12c2a39ay78phb8h2b8z4frz4hdd-Mopidy-Iris-3.29.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mnwn12c2a39ay78phb8h2b8z4frz4hdd-Mopidy-Iris-3.29.2/lib
patching script interpreter paths in /nix/store/mnwn12c2a39ay78phb8h2b8z4frz4hdd-Mopidy-Iris-3.29.2
/nix/store/mnwn12c2a39ay78phb8h2b8z4frz4hdd-Mopidy-Iris-3.29.2/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/mnwn12c2a39ay78phb8h2b8z4frz4hdd-Mopidy-Iris-3.29.2...
/nix/store/mnwn12c2a39ay78phb8h2b8z4frz4hdd-Mopidy-Iris-3.29.2
```
