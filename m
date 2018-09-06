From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.okteta: 0.25.2 -> 0.25.3
Date: Thu, 06 Sep 2018 23:18:41 +0000
Message-ID: <46221.c419271974@nixpkgs.nixlore.dev>
In-Reply-To: <46221@nixpkgs.nixlore.dev>
References: <46221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46221#issuecomment-419271974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46221&attempt_id=3292a41f-e958-43cc-9b9d-408099118bcb)

Attempted: kdeApplications.okteta

Partial log (click to expand)
```
shrinking /nix/store/cqc77w8bjjl0fswr2zr1fxd1b61smgi5-okteta-0.25.3/lib/libkasten3controllers.so.0.3.0
shrinking /nix/store/cqc77w8bjjl0fswr2zr1fxd1b61smgi5-okteta-0.25.3/lib/libkasten3gui.so.0.3.0
shrinking /nix/store/cqc77w8bjjl0fswr2zr1fxd1b61smgi5-okteta-0.25.3/lib/libkasten3core.so.0.3.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cqc77w8bjjl0fswr2zr1fxd1b61smgi5-okteta-0.25.3/lib  /nix/store/cqc77w8bjjl0fswr2zr1fxd1b61smgi5-okteta-0.25.3/bin
patching script interpreter paths in /nix/store/cqc77w8bjjl0fswr2zr1fxd1b61smgi5-okteta-0.25.3
/nix/store/cqc77w8bjjl0fswr2zr1fxd1b61smgi5-okteta-0.25.3/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cqc77w8bjjl0fswr2zr1fxd1b61smgi5-okteta-0.25.3...
postPatchMkspecs
postPatchMkspecs
```
