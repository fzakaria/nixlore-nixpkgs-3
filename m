From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtkwidget: init at 2.0.9.3
Date: Sun, 02 Sep 2018 18:28:54 +0000
Message-ID: <45955.c417949791@nixpkgs.nixlore.dev>
In-Reply-To: <45955@nixpkgs.nixlore.dev>
References: <45955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45955#issuecomment-417949791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45955&attempt_id=83c5318c-d7f3-4858-ae73-b37aa4d046dd)

Attempted: deepin.dtkcore, deepin.dtkwidget

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n65qc9nd8nrpyiqs1pfg5gidmca2wpqz-dtkwidget-2.0.9.3
shrinking /nix/store/n65qc9nd8nrpyiqs1pfg5gidmca2wpqz-dtkwidget-2.0.9.3/lib/dtk2/dtk-svgc
shrinking /nix/store/n65qc9nd8nrpyiqs1pfg5gidmca2wpqz-dtkwidget-2.0.9.3/lib/libdtkwidget.so.2.0.6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n65qc9nd8nrpyiqs1pfg5gidmca2wpqz-dtkwidget-2.0.9.3/lib
patching script interpreter paths in /nix/store/n65qc9nd8nrpyiqs1pfg5gidmca2wpqz-dtkwidget-2.0.9.3
checking for references to /build in /nix/store/n65qc9nd8nrpyiqs1pfg5gidmca2wpqz-dtkwidget-2.0.9.3...
postPatchMkspecs
postPatchMkspecs
```
