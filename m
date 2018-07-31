From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: init at 2.20
Date: Tue, 31 Jul 2018 21:51:18 +0000
Message-ID: <44178.c409379713@nixpkgs.nixlore.dev>
In-Reply-To: <44178@nixpkgs.nixlore.dev>
References: <44178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44178#issuecomment-409379713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44178&attempt_id=7cac0a8c-0b19-43e0-8ba0-abfddba738ce)

Attempted: liblinear

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jlyvj4m0rarwgcig3hfh1mwiaaf4fbg1-liblinear-2.20
shrinking /nix/store/jlyvj4m0rarwgcig3hfh1mwiaaf4fbg1-liblinear-2.20/lib/liblinear.3.so
shrinking /nix/store/jlyvj4m0rarwgcig3hfh1mwiaaf4fbg1-liblinear-2.20/bin/liblinear-train
shrinking /nix/store/jlyvj4m0rarwgcig3hfh1mwiaaf4fbg1-liblinear-2.20/bin/liblinear-predict
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jlyvj4m0rarwgcig3hfh1mwiaaf4fbg1-liblinear-2.20/lib  /nix/store/jlyvj4m0rarwgcig3hfh1mwiaaf4fbg1-liblinear-2.20/bin
patching script interpreter paths in /nix/store/jlyvj4m0rarwgcig3hfh1mwiaaf4fbg1-liblinear-2.20
checking for references to /build in /nix/store/jlyvj4m0rarwgcig3hfh1mwiaaf4fbg1-liblinear-2.20...
/nix/store/jlyvj4m0rarwgcig3hfh1mwiaaf4fbg1-liblinear-2.20
```
