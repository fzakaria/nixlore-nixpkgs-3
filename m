From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/weechat: backport to 18.09
Date: Sat, 22 Sep 2018 20:25:11 +0000
Message-ID: <46861.c423770882@nixpkgs.nixlore.dev>
In-Reply-To: <46861@nixpkgs.nixlore.dev>
References: <46861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46861#issuecomment-423770882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46861&attempt_id=f17ccc80-e113-48c2-a28b-33cb39b0e5b7)

Attempted: weechat

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gh4ia2xsy4i630skvk5byn3hwh1wfjpi-weechat-2.2-python/lib
patching script interpreter paths in /nix/store/gh4ia2xsy4i630skvk5byn3hwh1wfjpi-weechat-2.2-python
checking for references to /build in /nix/store/gh4ia2xsy4i630skvk5byn3hwh1wfjpi-weechat-2.2-python...
building '/nix/store/4pffml3a9s16qvyfnnddhpxqz6zdy699-weechat-plugins.drv'...
building '/nix/store/6b7a734mw7bp4wai898hp4rkfg79jlrm-weechat-headless.drv'...
building '/nix/store/c7ck2d36vm1li8z0llshy30h6d9gm4k9-weechat.drv'...
building '/nix/store/c2f3lfp8hpdv0dhnn5icziw0qs5chm4i-weechat-bin-env-2.2.drv'...
created 2 symlinks in user environment
/nix/store/3nasyjv4gd3mqzzga5pvif9x17zckzb1-weechat-bin-env-2.2
```
