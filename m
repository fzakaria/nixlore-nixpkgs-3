From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opal: build with gcc6
Date: Sun, 25 Mar 2018 17:25:02 +0000
Message-ID: <37776.c375987542@nixpkgs.nixlore.dev>
In-Reply-To: <37776@nixpkgs.nixlore.dev>
References: <37776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37776#issuecomment-375987542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37776&attempt_id=a446b6a8-7e48-48e4-8c65-79cb5b27d05e)

Attempted: opal

Partial log (click to expand)
```
shrinking /nix/store/swvfd0bryw5c34rhsflknwj2mxgc8kiy-opal-3.10.10/lib/opal-3.10.10/codecs/audio/speex_ptplugin.so
shrinking /nix/store/swvfd0bryw5c34rhsflknwj2mxgc8kiy-opal-3.10.10/lib/opal-3.10.10/codecs/audio/iLBC_ptplugin.so
shrinking /nix/store/swvfd0bryw5c34rhsflknwj2mxgc8kiy-opal-3.10.10/lib/opal-3.10.10/codecs/audio/gsmamrcodec_ptplugin.so
shrinking /nix/store/swvfd0bryw5c34rhsflknwj2mxgc8kiy-opal-3.10.10/lib/opal-3.10.10/codecs/audio/gsm0610_ptplugin.so
shrinking /nix/store/swvfd0bryw5c34rhsflknwj2mxgc8kiy-opal-3.10.10/lib/libopal.so.3.10.10
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/swvfd0bryw5c34rhsflknwj2mxgc8kiy-opal-3.10.10/lib
patching script interpreter paths in /nix/store/swvfd0bryw5c34rhsflknwj2mxgc8kiy-opal-3.10.10
checking for references to /build in /nix/store/swvfd0bryw5c34rhsflknwj2mxgc8kiy-opal-3.10.10...
/nix/store/swvfd0bryw5c34rhsflknwj2mxgc8kiy-opal-3.10.10
```
