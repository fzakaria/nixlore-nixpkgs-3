From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtkwidget: init at 2.0.9.3
Date: Sun, 02 Sep 2018 18:32:32 +0000
Message-ID: <45955.c417950068@nixpkgs.nixlore.dev>
In-Reply-To: <45955@nixpkgs.nixlore.dev>
References: <45955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45955#issuecomment-417950068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45955&attempt_id=38524c2b-e85f-40fc-99ea-7dbb9761367d)

Attempted: deepin.dtkcore, deepin.dtkwidget

Partial log (click to expand)
```
shrinking /nix/store/snlyh8a7hssz64gmdk0ca8iw8gnd21cm-dtkwidget-2.0.9.3/lib/dtk2/dtk-svgc
shrinking /nix/store/snlyh8a7hssz64gmdk0ca8iw8gnd21cm-dtkwidget-2.0.9.3/lib/libdtkwidget.so.2.0.6
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/snlyh8a7hssz64gmdk0ca8iw8gnd21cm-dtkwidget-2.0.9.3/lib
patching script interpreter paths in /nix/store/snlyh8a7hssz64gmdk0ca8iw8gnd21cm-dtkwidget-2.0.9.3
checking for references to /build in /nix/store/snlyh8a7hssz64gmdk0ca8iw8gnd21cm-dtkwidget-2.0.9.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/2b6yigc7nzlkhd21jx0lrq7lm6nqqbrq-dtkcore-2.0.9
/nix/store/snlyh8a7hssz64gmdk0ca8iw8gnd21cm-dtkwidget-2.0.9.3
```
