From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libngspice: 28 -> 29
Date: Mon, 19 Nov 2018 08:23:33 +0000
Message-ID: <50685.c439808219@nixpkgs.nixlore.dev>
In-Reply-To: <50685@nixpkgs.nixlore.dev>
References: <50685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50685#issuecomment-439808219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50685&attempt_id=43f9560f-d868-4a14-92b7-65ffab0afe04)

Attempted: libngspice

Partial log (click to expand)
```
shrinking /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29/lib/ngspice/digital.cm
shrinking /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29/lib/ngspice/xtraevt.cm
shrinking /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29/lib/ngspice/spice2poly.cm
shrinking /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29/lib/ngspice/xtradev.cm
shrinking /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29/lib/libngspice.so.0.0.0
gzipping man pages under /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29/lib  /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29/bin
patching script interpreter paths in /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29
checking for references to /build in /nix/store/kv48zlz4i5fwy46wpy1sr7xb3v9jyz4f-libngspice-29...
```
