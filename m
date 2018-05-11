From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: remove bashism from patch
Date: Fri, 11 May 2018 02:08:52 +0000
Message-ID: <40311.c388238354@nixpkgs.nixlore.dev>
In-Reply-To: <40311@nixpkgs.nixlore.dev>
References: <40311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40311#issuecomment-388238354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40311&attempt_id=d78cbf4b-017a-476c-b719-1e18f3116225)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
shrinking /nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/lib/enlightenment/modules/conf_theme/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/lib/enlightenment/modules/conf_intl/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/lib/enlightenment/modules/conf_display/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/lib/enlightenment/modules/conf_bindings/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/lib/enlightenment/modules/lokker/linux-gnu-x86_64-0.22/module.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/lib  /nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/bin
patching script interpreter paths in /nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3
/nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/bin/enlightenment_remote: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3...
```
