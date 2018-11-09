From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblcf: 0.5.3 -> 0.5.4
Date: Fri, 09 Nov 2018 20:15:13 +0000
Message-ID: <50061.c437482141@nixpkgs.nixlore.dev>
In-Reply-To: <50061@nixpkgs.nixlore.dev>
References: <50061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50061#issuecomment-437482141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50061&attempt_id=78a4bb25-fda4-428b-bc25-a0b6d35e85a4)

Attempted: liblcf

Partial log (click to expand)
```
 /nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/install -c -m 644 src/generated/rpg_treemap.h src/generated/rpg_troop.h src/generated/rpg_troopmember.h src/generated/rpg_trooppagecondition.h src/generated/ldb_trooppagecondition_flags.h src/generated/rpg_trooppage.h src/generated/rpg_variable.h '/nix/store/yvql8s9xxrvxyqwwkglljar5qfm28j5w-liblcf-0.5.4/include/liblcf'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yvql8s9xxrvxyqwwkglljar5qfm28j5w-liblcf-0.5.4
shrinking /nix/store/yvql8s9xxrvxyqwwkglljar5qfm28j5w-liblcf-0.5.4/lib/liblcf.so.0.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvql8s9xxrvxyqwwkglljar5qfm28j5w-liblcf-0.5.4/lib
patching script interpreter paths in /nix/store/yvql8s9xxrvxyqwwkglljar5qfm28j5w-liblcf-0.5.4
checking for references to /build in /nix/store/yvql8s9xxrvxyqwwkglljar5qfm28j5w-liblcf-0.5.4...
/nix/store/yvql8s9xxrvxyqwwkglljar5qfm28j5w-liblcf-0.5.4
```
