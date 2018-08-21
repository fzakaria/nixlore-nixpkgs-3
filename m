From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim-10_x: 10.7.0 -> 10.9.0
Date: Tue, 21 Aug 2018 19:55:00 +0000
Message-ID: <45172.c414800872@nixpkgs.nixlore.dev>
In-Reply-To: <45172@nixpkgs.nixlore.dev>
References: <45172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45172#issuecomment-414800872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45172&attempt_id=68248c01-eb9f-4143-a036-861edca96a7a)

Attempted: nodejs-slim-10_x

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/yh02scq25f5bh2z79z1aq6b22mm6hnc8-nodejs-slim-10.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yh02scq25f5bh2z79z1aq6b22mm6hnc8-nodejs-slim-10.9.0
shrinking /nix/store/yh02scq25f5bh2z79z1aq6b22mm6hnc8-nodejs-slim-10.9.0/bin/node
gzipping man pages under /nix/store/yh02scq25f5bh2z79z1aq6b22mm6hnc8-nodejs-slim-10.9.0/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/yh02scq25f5bh2z79z1aq6b22mm6hnc8-nodejs-slim-10.9.0/bin
patching script interpreter paths in /nix/store/yh02scq25f5bh2z79z1aq6b22mm6hnc8-nodejs-slim-10.9.0
checking for references to /build in /nix/store/yh02scq25f5bh2z79z1aq6b22mm6hnc8-nodejs-slim-10.9.0...
/nix/store/yh02scq25f5bh2z79z1aq6b22mm6hnc8-nodejs-slim-10.9.0
```
