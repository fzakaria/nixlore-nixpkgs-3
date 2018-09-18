From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/weechat: backport to 18.09
Date: Tue, 18 Sep 2018 20:26:23 +0000
Message-ID: <46861.c422540546@nixpkgs.nixlore.dev>
In-Reply-To: <46861@nixpkgs.nixlore.dev>
References: <46861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46861#issuecomment-422540546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46861&attempt_id=2f7aa49b-90a2-49d9-bd22-a1519894c6ff)

Attempted: weechat

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zw82zjjl1xfbamv040q9i5hhn26zs8fa-weechat-2.2-python/lib
patching script interpreter paths in /nix/store/zw82zjjl1xfbamv040q9i5hhn26zs8fa-weechat-2.2-python
checking for references to /build in /nix/store/zw82zjjl1xfbamv040q9i5hhn26zs8fa-weechat-2.2-python...
building '/nix/store/kb2298jb2r6gl85h0jscc1bzgnp06l8n-weechat-plugins.drv'...
building '/nix/store/ylnbn0aj0p7vj15jgymr3yp00zpsms95-weechat-headless.drv'...
building '/nix/store/iapskl5lrj5d48nv1piz2lr5ynm93kx1-weechat.drv'...
building '/nix/store/mfb91i5ga1x3956d12aqavcfryanfrhn-weechat-bin-env.drv'...
created 2 symlinks in user environment
/nix/store/0xbk1fsfw16msjscrpsrfsfix23gxs2b-weechat-bin-env
```
