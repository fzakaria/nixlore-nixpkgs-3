From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkspiffs: init at 0.2.3
Date: Mon, 01 Oct 2018 00:42:34 +0000
Message-ID: <46674.c425764647@nixpkgs.nixlore.dev>
In-Reply-To: <46674@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674#issuecomment-425764647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46674&attempt_id=bcfeaf79-3820-4381-949a-412f07903ce4)

Attempted: mkspiffs, mkspiffs-presets.arduino-esp8266, mkspiffs-presets.arduino-esp32, mkspiffs-presets.esp-idf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g3cbn2bh54xwd06jgl2n0q8a87lsq9nh-mkspiffs-0.2.3
shrinking /nix/store/g3cbn2bh54xwd06jgl2n0q8a87lsq9nh-mkspiffs-0.2.3/bin/mkspiffs
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g3cbn2bh54xwd06jgl2n0q8a87lsq9nh-mkspiffs-0.2.3/bin
patching script interpreter paths in /nix/store/g3cbn2bh54xwd06jgl2n0q8a87lsq9nh-mkspiffs-0.2.3
checking for references to /build in /nix/store/g3cbn2bh54xwd06jgl2n0q8a87lsq9nh-mkspiffs-0.2.3...
/nix/store/ysp2rshi2qzvhg8kz9ijssh9mi90xsnr-mkspiffs-0.2.3
/nix/store/79z6vn5wk9v1nzrijkin5nqdz8bk13x2-mkspiffs-0.2.3
/nix/store/xiy132mplnjqp3cm4drjlp27zi6wb3iv-mkspiffs-0.2.3
/nix/store/g3cbn2bh54xwd06jgl2n0q8a87lsq9nh-mkspiffs-0.2.3
```
