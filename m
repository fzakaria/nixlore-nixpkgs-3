From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.18.0 -> 0.19.0
Date: Sat, 27 Oct 2018 14:02:36 +0000
Message-ID: <49250.c433623022@nixpkgs.nixlore.dev>
In-Reply-To: <49250@nixpkgs.nixlore.dev>
References: <49250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49250#issuecomment-433623022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49250&attempt_id=0e405725-e344-4882-b4d1-98ae2ded553d)

Attempted: nim

Partial log (click to expand)
```
PASS: cycleleak C -d:release --gc:markAndSweep                     (3.16289592 secs)
PASS: cycleleak C --gc:boehm                                       (1.32490492 secs)
PASS: cycleleak C -d:release --gc:boehm                            (1.19588614 secs)
PASS: closureleak C                                                (3.68987894 secs)
PASS: closureleak C -d:release                                     (3.80776811 secs)
PASS: closureleak C -d:release -d:useRealtimeGC                    (3.86992311 secs)
PASS: closureleak C --gc:markAndSweep                              (3.14992309 secs)
PASS: closureleak C -d:release --gc:markAndSweep                   (3.86592388 secs)
building of '/nix/store/n834y56z1brj3ml7npm1zpyfm71ijxcy-nim-0.19.0.drv' timed out after 1800 seconds
error: build of '/nix/store/n834y56z1brj3ml7npm1zpyfm71ijxcy-nim-0.19.0.drv' failed
```
