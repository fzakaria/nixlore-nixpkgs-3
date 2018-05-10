From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plank: init at 0.11.4
Date: Thu, 10 May 2018 11:29:43 +0000
Message-ID: <40153.c388027919@nixpkgs.nixlore.dev>
In-Reply-To: <40153@nixpkgs.nixlore.dev>
References: <40153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40153#issuecomment-388027919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40153&attempt_id=62b988d2-523a-4b9a-918a-85d476730acb)

Attempted: plank

Partial log (click to expand)
```
shrinking /nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4/lib/plank/docklets/libdocklet-cpumonitor.so
shrinking /nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4/lib/plank/docklets/libdocklet-clock.so
shrinking /nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4/lib/plank/docklets/libdocklet-clippy.so
shrinking /nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4/lib/libplank.so.1.0.0
gzipping man pages under /nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4/lib  /nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4/bin
patching script interpreter paths in /nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4
checking for references to /build in /nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4...
/nix/store/qfwa8sjylkj9wri1j4wsw6rdx0kgjdym-plank-0.11.4
```
