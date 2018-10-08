From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdap: 3.19.1 -> 3.20.0
Date: Mon, 08 Oct 2018 17:18:12 +0000
Message-ID: <47785.c427913431@nixpkgs.nixlore.dev>
In-Reply-To: <47785@nixpkgs.nixlore.dev>
References: <47785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47785#issuecomment-427913431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47785&attempt_id=cce4e662-a841-4510-af6f-b475d6a382ed)

Attempted: libdap

Partial log (click to expand)
```
shrinking /nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0/lib/libdapclient.so.6.1.8
shrinking /nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0/lib/libdap.so.25.1.0
gzipping man pages under /nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0/lib  /nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0/bin
patching script interpreter paths in /nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0
/nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0/bin/dap-config-pkgconfig: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0/bin/dap-config: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0...
/nix/store/wzzwkybdijz9f8hxazdldhmh5dk27l7a-libdap-3.20.0
```
