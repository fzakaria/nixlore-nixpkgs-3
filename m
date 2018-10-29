From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 20:46:55 +0000
Message-ID: <49416.c434073334@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434073334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=e11d36c1-d3b1-4893-b344-daeed51295cf)

Attempted: texlive.combined.scheme-minimal

The following builds were skipped because they don't evaluate on aarch64-linux: texlive.combined.scheme-full

Partial log (click to expand)
```
'/nix/store/dk4d0898pzk84ds67z811sh3frcqqn5a-texlive-combined-minimal-2018/bin/fmtutil-sys' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/fmtutil-sys.sh'
'/nix/store/dk4d0898pzk84ds67z811sh3frcqqn5a-texlive-combined-minimal-2018/bin/fmtutil-user' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/fmtutil-user.sh'
'/nix/store/dk4d0898pzk84ds67z811sh3frcqqn5a-texlive-combined-minimal-2018/bin/rungs' -> '/nix/store/qhmxgxmcajhdvwiy1l1nb46wg22sijmz-texlive-texlive-scripts-2018/scripts/texlive/rungs.tlu'
'/nix/store/dk4d0898pzk84ds67z811sh3frcqqn5a-texlive-combined-minimal-2018/bin/updmap-sys' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/updmap-sys.sh'
'/nix/store/dk4d0898pzk84ds67z811sh3frcqqn5a-texlive-combined-minimal-2018/bin/updmap-user' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/updmap-user.sh'
Wrapping './bin/fmtutil-user' and patching shebang '/bin/sh'
Wrapping './bin/rungs' and patching shebang '/usr/bin/env texlua'
Wrapping './bin/simpdftex' and patching shebang '/bin/sh'
Wrapping './bin/updmap-user' and patching shebang '/bin/sh'
/nix/store/dk4d0898pzk84ds67z811sh3frcqqn5a-texlive-combined-minimal-2018
```
