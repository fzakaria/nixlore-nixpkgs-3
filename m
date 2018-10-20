From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.0.2 -> 1.0.4
Date: Sat, 20 Oct 2018 16:34:30 +0000
Message-ID: <48522.c431596896@nixpkgs.nixlore.dev>
In-Reply-To: <48522@nixpkgs.nixlore.dev>
References: <48522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48522#issuecomment-431596896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48522&attempt_id=116aaa0d-9368-4eaa-a6f7-ccfd455299c9)

Attempted: tests.flatpak

Partial log (click to expand)
```
machine# 127.0.0.1 - - [20/Oct/2018 16:34:27] "GET /test/objects/24/acbb915c6ac43f3ece67dedf1ad4c4500de87a4533b0a2090cb1c535560586.dirtree HTTP/1.1" 200 -
machine# 127.0.0.1 - - [20/Oct/2018 16:34:27] "GET /test/objects/fd/23fcc13a3efc9bfbf12e69fc82686ffa0904223c0ca650383cd0b82bb08322.dirmeta HTTP/1.1" 200 -
machine# 127.0.0.1 - - [20/Oct/2018 16:34:27] "GET /test/objects/54/2b14975bb28ba3a0b02b1145c19f9a4ee911e95e586e3b6897687530139e5f.filez HTTP/1.1" 200 -
machine# [ 3595.469638] flatpak[24698]: libostree pull from 'test-repo' for app/org.test.Writable/aarch64/master complete
machine# security: GPG: summary+commit http: TLS
machine# non-delta: meta: 5 content: 2
machine# transfer: secs: 0 size: 954 bytes
machine# [ 3596.004460] gnome-desktop-testing-runner[943]: Executing: flatpak/test-run@system,nodeltas.wrap.test
building of '/nix/store/b18sn07ngj3j1xgl43wyc9bsjwdzpz92-vm-test-run-flatpak.drv' timed out after 3600 seconds
error: build of '/nix/store/b18sn07ngj3j1xgl43wyc9bsjwdzpz92-vm-test-run-flatpak.drv' failed
```
