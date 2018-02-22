From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: embed path to xrandr
Date: Thu, 22 Feb 2018 07:43:56 +0000
Message-ID: <35314.c367593790@nixpkgs.nixlore.dev>
In-Reply-To: <35314@nixpkgs.nixlore.dev>
References: <35314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35314#issuecomment-367593790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35314&attempt_id=610472fb-9294-4317-aa57-825f477378ee)

Partial log (click to expand)
```
    udevadm control --reload-rules

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2parkw6k0idq8bmja2yzxz7mmsplgn9a-autorandr-1.4
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2parkw6k0idq8bmja2yzxz7mmsplgn9a-autorandr-1.4/lib  /nix/store/2parkw6k0idq8bmja2yzxz7mmsplgn9a-autorandr-1.4/bin 
patching script interpreter paths in /nix/store/2parkw6k0idq8bmja2yzxz7mmsplgn9a-autorandr-1.4
/nix/store/2parkw6k0idq8bmja2yzxz7mmsplgn9a-autorandr-1.4/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python"
checking for references to /tmp/nix-build-autorandr-1.4.drv-0 in /nix/store/2parkw6k0idq8bmja2yzxz7mmsplgn9a-autorandr-1.4...
/nix/store/2parkw6k0idq8bmja2yzxz7mmsplgn9a-autorandr-1.4
```
