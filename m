From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sord: 0.16.0 -> 0.16.2
Date: Tue, 21 Aug 2018 18:22:00 +0000
Message-ID: <44690.c414773491@nixpkgs.nixlore.dev>
In-Reply-To: <44690@nixpkgs.nixlore.dev>
References: <44690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44690#issuecomment-414773491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44690&attempt_id=fadf1eed-d041-49bf-88ca-88d1e779d02b)

Attempted: sord

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2
shrinking /nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2/lib/libsord-0.so.0.16.2
shrinking /nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2/bin/sordi
shrinking /nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2/bin/sord_validate
gzipping man pages under /nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2/share/man/
/nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip is /nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip
stripping (with command /nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip and flags -S) in /nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2/lib  /nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2/bin
patching script interpreter paths in /nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2
checking for references to /build in /nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2...
/nix/store/agz2ncsc8q1yy1gjhx3g80rw1fs1fvs0-sord-0.16.2
```
