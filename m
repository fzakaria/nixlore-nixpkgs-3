From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.14 -> 2.4.15
Date: Fri, 09 Nov 2018 23:46:16 +0000
Message-ID: <50087.c437530482@nixpkgs.nixlore.dev>
In-Reply-To: <50087@nixpkgs.nixlore.dev>
References: <50087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50087#issuecomment-437530482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50087&attempt_id=96e265c5-c28c-4186-980f-8c35cf5b9310)

Attempted: igv

Partial log (click to expand)
```
'lib/batik-codec-1.10.jar' -> '/nix/store/8f51drx5yn8w869l7mg0qi07jniv8ywv-igv-2.4.15/share/lib/batik-codec-1.10.jar'
'lib/log4j-core-2.11.0.jar' -> '/nix/store/8f51drx5yn8w869l7mg0qi07jniv8ywv-igv-2.4.15/share/lib/log4j-core-2.11.0.jar'
'readme.txt' -> '/nix/store/8f51drx5yn8w869l7mg0qi07jniv8ywv-igv-2.4.15/share/readme.txt'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8f51drx5yn8w869l7mg0qi07jniv8ywv-igv-2.4.15/bin
patching script interpreter paths in /nix/store/8f51drx5yn8w869l7mg0qi07jniv8ywv-igv-2.4.15
/nix/store/8f51drx5yn8w869l7mg0qi07jniv8ywv-igv-2.4.15/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/8f51drx5yn8w869l7mg0qi07jniv8ywv-igv-2.4.15/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/8f51drx5yn8w869l7mg0qi07jniv8ywv-igv-2.4.15
```
