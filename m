From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: fix CVE-2018-6951
Date: Tue, 17 Apr 2018 11:16:17 +0000
Message-ID: <39045.c381953311@nixpkgs.nixlore.dev>
In-Reply-To: <39045@nixpkgs.nixlore.dev>
References: <39045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39045#issuecomment-381953311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39045&attempt_id=74bf0cad-009e-48a0-a0d7-75c32d4f9e51)

Attempted: gnupatch

Partial log (click to expand)
```
make[2]: Leaving directory '/build/patch-2.7.6'
make[1]: Leaving directory '/build/patch-2.7.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nmf4pcf2ya2qzg5k4cws2zb26w3fxivz-patch-2.7.6
shrinking /nix/store/nmf4pcf2ya2qzg5k4cws2zb26w3fxivz-patch-2.7.6/bin/patch
gzipping man pages under /nix/store/nmf4pcf2ya2qzg5k4cws2zb26w3fxivz-patch-2.7.6/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmf4pcf2ya2qzg5k4cws2zb26w3fxivz-patch-2.7.6/bin
checking for references to /build in /nix/store/nmf4pcf2ya2qzg5k4cws2zb26w3fxivz-patch-2.7.6...
/nix/store/nmf4pcf2ya2qzg5k4cws2zb26w3fxivz-patch-2.7.6
```
