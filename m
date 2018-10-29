From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 20:30:17 +0000
Message-ID: <49416.c434067579@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434067579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=d14857c1-3a3d-4bdf-b595-a758f4f385a7)

Attempted: texlive.combined.scheme-minimal

The following builds were skipped because they don't evaluate on aarch64-linux: texlive.combined.scheme-full

Partial log (click to expand)
```
  /nix/store/nrr46hgirrn6b0mps7qnjp665f3vib15-texlive-combined-minimal-2018/share/texmf-config/web2c/updmap.cfg
'/nix/store/nrr46hgirrn6b0mps7qnjp665f3vib15-texlive-combined-minimal-2018/bin/simpdftex' -> '/nix/store/xvyrbd7y1x77lp19rsdwm4hw1krdivpa-texlive-pdftex-2018/scripts/simpdftex/simpdftex'
'/nix/store/nrr46hgirrn6b0mps7qnjp665f3vib15-texlive-combined-minimal-2018/bin/fmtutil-sys' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/fmtutil-sys.sh'
'/nix/store/nrr46hgirrn6b0mps7qnjp665f3vib15-texlive-combined-minimal-2018/bin/fmtutil-user' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/fmtutil-user.sh'
'/nix/store/nrr46hgirrn6b0mps7qnjp665f3vib15-texlive-combined-minimal-2018/bin/rungs' -> '/nix/store/qhmxgxmcajhdvwiy1l1nb46wg22sijmz-texlive-texlive-scripts-2018/scripts/texlive/rungs.tlu'
'/nix/store/nrr46hgirrn6b0mps7qnjp665f3vib15-texlive-combined-minimal-2018/bin/updmap-sys' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/updmap-sys.sh'
'/nix/store/nrr46hgirrn6b0mps7qnjp665f3vib15-texlive-combined-minimal-2018/bin/updmap-user' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/updmap-user.sh'
Testing restricted mode
builder for '/nix/store/99jk3w6n25rdbcwxs63r6ls191ja9mhf-texlive-combined-minimal-2018.drv' failed with exit code 1
error: build of '/nix/store/99jk3w6n25rdbcwxs63r6ls191ja9mhf-texlive-combined-minimal-2018.drv' failed
```
