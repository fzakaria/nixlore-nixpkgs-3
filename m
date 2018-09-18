From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/weechat: backport to 18.09
Date: Tue, 18 Sep 2018 20:27:07 +0000
Message-ID: <46861.c422540850@nixpkgs.nixlore.dev>
In-Reply-To: <46861@nixpkgs.nixlore.dev>
References: <46861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46861#issuecomment-422540850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46861&attempt_id=f61beefe-796b-4d0b-814e-723b7fe9a618)

Attempted: weechat

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bmdyrm4l8hadkb0syyg5139s02qiaph6-weechat-2.2-python/lib
patching script interpreter paths in /nix/store/bmdyrm4l8hadkb0syyg5139s02qiaph6-weechat-2.2-python
checking for references to /build in /nix/store/bmdyrm4l8hadkb0syyg5139s02qiaph6-weechat-2.2-python...
building '/nix/store/l1mmzvrc6kjsn0bd42847m17hnpxpcgc-weechat-plugins.drv'...
building '/nix/store/rdr5am8p6v25gssc3h04vq5n8fqvf4xy-weechat-headless.drv'...
building '/nix/store/4l1gvr1l714l5k1y11m2hs19hc7i165p-weechat.drv'...
building '/nix/store/c9gc0lfq4qhl2kdk85369c6cbbf6ibd7-weechat-bin-env.drv'...
created 2 symlinks in user environment
/nix/store/8i8yr0lvrvwdjwd91dgp4clzq9ilmlmy-weechat-bin-env
```
