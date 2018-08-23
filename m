From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:49:00 +0000
Message-ID: <45520.c415595513@nixpkgs.nixlore.dev>
In-Reply-To: <45520@nixpkgs.nixlore.dev>
References: <45520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45520#issuecomment-415595513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45520&attempt_id=dd4f5ab2-580e-4756-b1dc-37585b1bb849)

Attempted: padthv1

Partial log (click to expand)
```
shrinking /nix/store/4msfff7pkkj3ckaf7sgi6arrfbi4l5am-padthv1-0.9.2/lib/lv2/padthv1.lv2/padthv1.so
shrinking /nix/store/4msfff7pkkj3ckaf7sgi6arrfbi4l5am-padthv1-0.9.2/lib/libpadthv1.so.0.9.2
shrinking /nix/store/4msfff7pkkj3ckaf7sgi6arrfbi4l5am-padthv1-0.9.2/lib/libpadthv1_ui.so.0.9.2
gzipping man pages under /nix/store/4msfff7pkkj3ckaf7sgi6arrfbi4l5am-padthv1-0.9.2/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/4msfff7pkkj3ckaf7sgi6arrfbi4l5am-padthv1-0.9.2/lib  /nix/store/4msfff7pkkj3ckaf7sgi6arrfbi4l5am-padthv1-0.9.2/bin
patching script interpreter paths in /nix/store/4msfff7pkkj3ckaf7sgi6arrfbi4l5am-padthv1-0.9.2
checking for references to /build in /nix/store/4msfff7pkkj3ckaf7sgi6arrfbi4l5am-padthv1-0.9.2...
postPatchMkspecs
/nix/store/4msfff7pkkj3ckaf7sgi6arrfbi4l5am-padthv1-0.9.2
```
