From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatling: 0.13 -> 0.15
Date: Fri, 30 Mar 2018 02:26:48 +0000
Message-ID: <38095.c377427835@nixpkgs.nixlore.dev>
In-Reply-To: <38095@nixpkgs.nixlore.dev>
References: <38095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38095#issuecomment-377427835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38095&attempt_id=0bff80d5-8262-4fa2-91fd-217e8852fd75)

Attempted: gatling

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cgm757hyy2sfrmc7qk1xjwp8rv784bcn-gatling-0.15
shrinking /nix/store/cgm757hyy2sfrmc7qk1xjwp8rv784bcn-gatling-0.15/bin/getlinks
shrinking /nix/store/cgm757hyy2sfrmc7qk1xjwp8rv784bcn-gatling-0.15/bin/dl
shrinking /nix/store/cgm757hyy2sfrmc7qk1xjwp8rv784bcn-gatling-0.15/bin/gatling
gzipping man pages under /nix/store/cgm757hyy2sfrmc7qk1xjwp8rv784bcn-gatling-0.15/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cgm757hyy2sfrmc7qk1xjwp8rv784bcn-gatling-0.15/bin
patching script interpreter paths in /nix/store/cgm757hyy2sfrmc7qk1xjwp8rv784bcn-gatling-0.15
checking for references to /build in /nix/store/cgm757hyy2sfrmc7qk1xjwp8rv784bcn-gatling-0.15...
/nix/store/cgm757hyy2sfrmc7qk1xjwp8rv784bcn-gatling-0.15
```
