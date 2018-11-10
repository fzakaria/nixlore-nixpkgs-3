From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dtkwidget: 2.0.9.4 -> 2.0.9.7
Date: Sat, 10 Nov 2018 11:27:29 +0000
Message-ID: <50159.c437577242@nixpkgs.nixlore.dev>
In-Reply-To: <50159@nixpkgs.nixlore.dev>
References: <50159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50159#issuecomment-437577242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50159&attempt_id=dc0857f1-9ca1-43f2-a751-cbe518b94867)

Attempted: deepin.dtkwidget

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fjx4cbddywcsffpkrl1gd07c4gkrkj8n-dtkwidget-2.0.9.7
shrinking /nix/store/fjx4cbddywcsffpkrl1gd07c4gkrkj8n-dtkwidget-2.0.9.7/lib/dtk2/dtk-svgc
shrinking /nix/store/fjx4cbddywcsffpkrl1gd07c4gkrkj8n-dtkwidget-2.0.9.7/lib/libdtkwidget.so.2.0.6
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fjx4cbddywcsffpkrl1gd07c4gkrkj8n-dtkwidget-2.0.9.7/lib
patching script interpreter paths in /nix/store/fjx4cbddywcsffpkrl1gd07c4gkrkj8n-dtkwidget-2.0.9.7
checking for references to /build in /nix/store/fjx4cbddywcsffpkrl1gd07c4gkrkj8n-dtkwidget-2.0.9.7...
postPatchMkspecs
postPatchMkspecs
```
