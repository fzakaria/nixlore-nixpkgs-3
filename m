From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Fri, 07 Sep 2018 12:00:12 +0000
Message-ID: <45728.c419417717@nixpkgs.nixlore.dev>
In-Reply-To: <45728@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#issuecomment-419417717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45728&attempt_id=848a839a-7752-4014-ab3f-cd254ba18f44)

Attempted: weechat

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1c3drc6cfx3w0xa4hai4ii3gnyb8fhf2-weechat-2.2-python/lib
patching script interpreter paths in /nix/store/1c3drc6cfx3w0xa4hai4ii3gnyb8fhf2-weechat-2.2-python
checking for references to /build in /nix/store/1c3drc6cfx3w0xa4hai4ii3gnyb8fhf2-weechat-2.2-python...
building '/nix/store/i3afih08s06c5wb9b9jsj00nck3wyaxg-weechat-plugins.drv'...
building '/nix/store/bj3ibijv09dh8q224n0xc268dln0xyib-weechat-headless.drv'...
building '/nix/store/5gay07v7b8qhdjiv4if2hshq03fj8igg-weechat.drv'...
building '/nix/store/2bcyrzs2k9rsg074qnmvcsq0f3d92r7r-weechat-bin-env.drv'...
created 2 symlinks in user environment
/nix/store/gkmkgwr85fsyxw147c90rvajqij2pl7r-weechat-bin-env
```
