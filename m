From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Thu, 22 Mar 2018 18:21:21 +0000
Message-ID: <37589.c375409352@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375409352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=b45051e3-f170-4fe6-a535-844209757839)

Attempted: guile_2_2, guile_2_0

The following builds were skipped because they don't evaluate on x86_64-darwin: lilypond, guile_1_8

Partial log (click to expand)
```
/nix/store/11zdkyc2sd60pg8ybh1bhs3izf330rc6-guile-2.2.3/bin/.guile-snarf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/11zdkyc2sd60pg8ybh1bhs3izf330rc6-guile-2.2.3/bin/guild: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/11zdkyc2sd60pg8ybh1bhs3izf330rc6-guile-2.2.3/bin/guile-config: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/frb4dfqsbgvaw2ldz0f29vr122xx36s5-guile-2.2.3-dev/lib
patching script interpreter paths in /nix/store/frb4dfqsbgvaw2ldz0f29vr122xx36s5-guile-2.2.3-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/23xh3gfw50n7rpxcglq1aabn8cir92j2-guile-2.2.3-info
/nix/store/11zdkyc2sd60pg8ybh1bhs3izf330rc6-guile-2.2.3
/nix/store/np51xpami7kpj5qmniw362ajfjynp2l1-guile-2.0.13
```
