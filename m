From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.3 -> 3.11.4
Date: Sat, 01 Sep 2018 11:03:03 +0000
Message-ID: <45836.c417851070@nixpkgs.nixlore.dev>
In-Reply-To: <45836@nixpkgs.nixlore.dev>
References: <45836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45836#issuecomment-417851070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45836&attempt_id=e2fc51eb-89f7-4dd7-8a01-a8703aeb0c56)

Attempted: facter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d115jvx908v4f4q7349fbyzqqy3r9l0i-facter-3.11.4
shrinking /nix/store/d115jvx908v4f4q7349fbyzqqy3r9l0i-facter-3.11.4/lib/libfacter.so.3.11.4
shrinking /nix/store/d115jvx908v4f4q7349fbyzqqy3r9l0i-facter-3.11.4/bin/facter
gzipping man pages under /nix/store/d115jvx908v4f4q7349fbyzqqy3r9l0i-facter-3.11.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d115jvx908v4f4q7349fbyzqqy3r9l0i-facter-3.11.4/lib  /nix/store/d115jvx908v4f4q7349fbyzqqy3r9l0i-facter-3.11.4/bin
patching script interpreter paths in /nix/store/d115jvx908v4f4q7349fbyzqqy3r9l0i-facter-3.11.4
checking for references to /build in /nix/store/d115jvx908v4f4q7349fbyzqqy3r9l0i-facter-3.11.4...
/nix/store/d115jvx908v4f4q7349fbyzqqy3r9l0i-facter-3.11.4
```
