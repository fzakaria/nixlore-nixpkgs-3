From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.4.0 -> 2.4.2
Date: Sun, 18 Nov 2018 07:28:17 +0000
Message-ID: <50543.c439673413@nixpkgs.nixlore.dev>
In-Reply-To: <50543@nixpkgs.nixlore.dev>
References: <50543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50543#issuecomment-439673413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50543&attempt_id=10cd1ef0-b508-432d-980a-e0d7387af1be)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/rcwa21p4r8x3ax4wz7cn4l03hsljflwq-urh-2.4.2/lib/python3.6/site-packages/urh/dev/native/lib/limesdr.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/rcwa21p4r8x3ax4wz7cn4l03hsljflwq-urh-2.4.2/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rcwa21p4r8x3ax4wz7cn4l03hsljflwq-urh-2.4.2/lib  /nix/store/rcwa21p4r8x3ax4wz7cn4l03hsljflwq-urh-2.4.2/bin
patching script interpreter paths in /nix/store/rcwa21p4r8x3ax4wz7cn4l03hsljflwq-urh-2.4.2
checking for references to /build in /nix/store/rcwa21p4r8x3ax4wz7cn4l03hsljflwq-urh-2.4.2...
wrapping `/nix/store/rcwa21p4r8x3ax4wz7cn4l03hsljflwq-urh-2.4.2/bin/urh_cli'...
wrapping `/nix/store/rcwa21p4r8x3ax4wz7cn4l03hsljflwq-urh-2.4.2/bin/urh'...
postPatchMkspecs
/nix/store/rcwa21p4r8x3ax4wz7cn4l03hsljflwq-urh-2.4.2
```
