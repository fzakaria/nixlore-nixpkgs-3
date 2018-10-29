From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.18.0 -> 0.19.0
Date: Mon, 29 Oct 2018 00:16:21 +0000
Message-ID: <49250.c433755938@nixpkgs.nixlore.dev>
In-Reply-To: <49250@nixpkgs.nixlore.dev>
References: <49250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49250#issuecomment-433755938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49250&attempt_id=2aad46c5-99cd-4962-b7c1-78829f562a1c)

Attempted: nim

Partial log (click to expand)
```
PASS: stackrefleak C -d:release --gc:boehm                         (1.88382483 secs)
PASS: cyclecollector C                                             (3.06635785 secs)
PASS: cyclecollector C -d:release                                  (3.41082907 secs)
PASS: cyclecollector C -d:release -d:useRealtimeGC                 (3.43448997 secs)
PASS: cyclecollector C --gc:markAndSweep                           (2.60068607 secs)
PASS: cyclecollector C -d:release --gc:markAndSweep                (2.96925998 secs)
PASS: cyclecollector C --gc:boehm                                  (1.24932003 secs)
PASS: cyclecollector C -d:release --gc:boehm                       (0.91260719 secs)
/build/nim-0.19.0/tests/testament/tester html
/nix/store/7nxv376k3ry7khwmrd5axy7mbn8nnnlg-nim-0.19.0
```
