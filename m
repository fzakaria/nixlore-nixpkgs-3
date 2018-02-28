From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ola: 0.10.5 -> 0.10.6
Date: Wed, 28 Feb 2018 02:37:39 +0000
Message-ID: <35929.c369101355@nixpkgs.nixlore.dev>
In-Reply-To: <35929@nixpkgs.nixlore.dev>
References: <35929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35929#issuecomment-369101355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35929&attempt_id=773a4fc4-3747-4ff2-94d4-b8c4174d9788)

Partial log (click to expand)
```
shrinking /nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6/lib/libolaopendmx.so.0.0.0
shrinking /nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6/lib/libolashownet.so.0.0.0
shrinking /nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6/lib/libolaserver.so.0.0.0
shrinking /nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6/lib/libolaserverplugininterface.so.0.0.0
gzipping man pages under /nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6/lib  /nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6/bin 
patching script interpreter paths in /nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6
checking for references to /tmp/nix-build-ola-0.10.6.drv-0 in /nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6...
/nix/store/vsgqasz32h5fmhmka4s357yf5341bmh0-ola-0.10.6
```
