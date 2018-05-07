From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages{v6,v8}: update
Date: Mon, 07 May 2018 09:41:34 +0000
Message-ID: <39804.c387013958@nixpkgs.nixlore.dev>
In-Reply-To: <39804@nixpkgs.nixlore.dev>
References: <39804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39804#issuecomment-387013958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39804&attempt_id=57936d7d-8763-4588-9767-84a146dc136c)

Attempted: nodePackages.elm-oracle, nodePackages.imapnotify

Partial log (click to expand)
```
mv@2.1.1 /nix/store/ig980smxh9bfis272cbsh034k10dp7yx-node-imapnotify-0.4.1/lib/node_modules/imapnotify/node_modules/mv
ncp@2.0.0 /nix/store/ig980smxh9bfis272cbsh034k10dp7yx-node-imapnotify-0.4.1/lib/node_modules/imapnotify/node_modules/ncp
rimraf@2.4.5 /nix/store/ig980smxh9bfis272cbsh034k10dp7yx-node-imapnotify-0.4.1/lib/node_modules/imapnotify/node_modules/rimraf
safe-json-stringify@1.1.0 /nix/store/ig980smxh9bfis272cbsh034k10dp7yx-node-imapnotify-0.4.1/lib/node_modules/imapnotify/node_modules/safe-json-stringify
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ig980smxh9bfis272cbsh034k10dp7yx-node-imapnotify-0.4.1
patching script interpreter paths in /nix/store/ig980smxh9bfis272cbsh034k10dp7yx-node-imapnotify-0.4.1
checking for references to /build in /nix/store/ig980smxh9bfis272cbsh034k10dp7yx-node-imapnotify-0.4.1...
/nix/store/7j6iw31g4h0mjjddcaf47xl792hk2i3z-node-elm-oracle-1.1.1
/nix/store/ig980smxh9bfis272cbsh034k10dp7yx-node-imapnotify-0.4.1
```
