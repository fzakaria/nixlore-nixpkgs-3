From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Fri, 07 Sep 2018 12:03:12 +0000
Message-ID: <45728.c419418340@nixpkgs.nixlore.dev>
In-Reply-To: <45728@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#issuecomment-419418340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45728&attempt_id=be31a0c1-d2ee-4777-8bf1-e2cd5b0b175c)

Attempted: weechat

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ncgf7b9c9iiflw8qngi2argvl749zr13-weechat-2.2-python/lib
patching script interpreter paths in /nix/store/ncgf7b9c9iiflw8qngi2argvl749zr13-weechat-2.2-python
checking for references to /build in /nix/store/ncgf7b9c9iiflw8qngi2argvl749zr13-weechat-2.2-python...
building '/nix/store/02y5rfbm4q4smv92qa3xb31a65zv165v-weechat-plugins.drv'...
building '/nix/store/2wnb41yg1s6bbwaz6i13wkxm304awya8-weechat-headless.drv'...
building '/nix/store/f2kfwhh1f2hj519w2likc6nsj9imr9lr-weechat.drv'...
building '/nix/store/6pg1xpiskkslqw1g9jbxfdky7m9rcdvs-weechat-bin-env.drv'...
created 2 symlinks in user environment
/nix/store/5sx11mjwaq4mil6mm25k36kwg949blrs-weechat-bin-env
```
