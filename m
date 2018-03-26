From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vde2: musl patch
Date: Mon, 26 Mar 2018 00:43:59 +0000
Message-ID: <37816.c376017514@nixpkgs.nixlore.dev>
In-Reply-To: <37816@nixpkgs.nixlore.dev>
References: <37816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37816#issuecomment-376017514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37816&attempt_id=1ca529d1-2ce1-422f-a15b-4592cba0bed4)

Attempted: vde2

Partial log (click to expand)
```
shrinking /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/lib/libvdehist.so.0.0.1
shrinking /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/libexec/vdetap
gzipping man pages under /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/lib  /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/libexec  /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/bin  /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/sbin
patching script interpreter paths in /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2
/nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/lib/python2.7/site-packages/VdePlug.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/2wz82cx7h9hvv78hk3jm5zmr46sii82y-python-2.7.14/bin/python"
checking for references to /build in /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2...
moving /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/sbin/* to /nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2/bin
/nix/store/cm6fdyyr8v1rg1nbga3zpfga3rjwd3qk-vde2-2.3.2
```
