From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-xmpp: create proper runtime environment
Date: Wed, 08 Aug 2018 18:34:24 +0000
Message-ID: <44729.c411507926@nixpkgs.nixlore.dev>
In-Reply-To: <44729@nixpkgs.nixlore.dev>
References: <44729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44729#issuecomment-411507926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44729&attempt_id=0329dd43-2790-4cdc-91a4-2c93da22443b)

Attempted: weechat-xmpp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7dk93ahkl7bsh2afyiswmcznx7mqmlnr-weechat-jabber-2017-08-30
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7dk93ahkl7bsh2afyiswmcznx7mqmlnr-weechat-jabber-2017-08-30
checking for references to /build in /nix/store/7dk93ahkl7bsh2afyiswmcznx7mqmlnr-weechat-jabber-2017-08-30...
/nix/store/7dk93ahkl7bsh2afyiswmcznx7mqmlnr-weechat-jabber-2017-08-30
```
