From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Thu, 22 Mar 2018 13:47:28 +0000
Message-ID: <36469.c375311664@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469#issuecomment-375311664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36469&attempt_id=5a6fa744-befa-480b-9017-29e8953e2dcd)

Attempted: vala_0_38

Partial log (click to expand)
```
Patching '/nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8/lib/pkgconfig/vapigen-0.38.pc' includedir to output /nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8
Patching '/nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8/lib/pkgconfig/vapigen.pc' includedir to output /nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8
gzipping man pages under /nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8/lib  /nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8/bin
patching script interpreter paths in /nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8
/nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x8q63w9vz8a7ig14av0cshbf7p4f61yn-vala-0.38.8-devdoc
/nix/store/6a5ygykcjcgnr1cr34k4bhppddbd6pf7-vala-0.38.8
```
