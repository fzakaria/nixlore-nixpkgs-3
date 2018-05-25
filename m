From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 23:47:58 +0000
Message-ID: <41009.c392215305@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-392215305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=a87d03f7-c8cb-478f-b7b5-201101755de7)

Attempted: gimp, okteta, simgrid, yuicompressor

The following builds were skipped because they don't evaluate on x86_64-linux: atlassian-cli, renoise

Partial log (click to expand)
```
shrinking /nix/store/ws2s5sairmwv793j7msjnmjy7lsk33gm-okteta-17.12.3/lib/qt-5.10/plugins/oktetapart.so
shrinking /nix/store/ws2s5sairmwv793j7msjnmjy7lsk33gm-okteta-17.12.3/lib/qt-5.10/plugins/designer/oktetawidgets.so
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ws2s5sairmwv793j7msjnmjy7lsk33gm-okteta-17.12.3/lib  /nix/store/ws2s5sairmwv793j7msjnmjy7lsk33gm-okteta-17.12.3/bin
patching script interpreter paths in /nix/store/ws2s5sairmwv793j7msjnmjy7lsk33gm-okteta-17.12.3
/nix/store/ws2s5sairmwv793j7msjnmjy7lsk33gm-okteta-17.12.3/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ws2s5sairmwv793j7msjnmjy7lsk33gm-okteta-17.12.3...
postPatchMkspecs
postPatchMkspecs
error: build of '/nix/store/8ip70vy75x8k9yvx6ya3baq75y7jmchr-gimp-2.10.2.drv' failed
```
