From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lxqt: 0.12.0 -> 0.13.0
Date: Sun, 29 Jul 2018 18:28:49 +0000
Message-ID: <40982.c408696216@nixpkgs.nixlore.dev>
In-Reply-To: <40982@nixpkgs.nixlore.dev>
References: <40982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40982#issuecomment-408696216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40982&attempt_id=236d3fc1-27b9-4363-ac09-e1fdaf3937cd)

Attempted: lxqt.lxqt-panel, lxqt.lxqt-session, pcmanfm-qt, lxqt.lxqt-config

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/23y90v21d3pdbgjkddnr3fw9bcxbycmj-lxqt-panel-0.13.0/lib  /nix/store/23y90v21d3pdbgjkddnr3fw9bcxbycmj-lxqt-panel-0.13.0/bin
patching script interpreter paths in /nix/store/23y90v21d3pdbgjkddnr3fw9bcxbycmj-lxqt-panel-0.13.0
checking for references to /build in /nix/store/23y90v21d3pdbgjkddnr3fw9bcxbycmj-lxqt-panel-0.13.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/23y90v21d3pdbgjkddnr3fw9bcxbycmj-lxqt-panel-0.13.0
/nix/store/2yjc747xhw6wvy3yayzj7w4xjjk92alv-lxqt-session-0.13.0
/nix/store/14n6xy3zspg97rk1qa1kyyn0irxl2r38-pcmanfm-qt-0.13.0
/nix/store/0z8rf7jav3nl16mrg8nf8bdp6r09w9a7-lxqt-config-0.13.0
```
