From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: 1.7.2 -> 1.8.0
Date: Fri, 06 Apr 2018 17:48:04 +0000
Message-ID: <38517.c379327250@nixpkgs.nixlore.dev>
In-Reply-To: <38517@nixpkgs.nixlore.dev>
References: <38517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38517#issuecomment-379327250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38517&attempt_id=718b4b2d-6457-4946-98ac-f9adf49dbcf4)

Attempted: openttd

Partial log (click to expand)
```
[INSTALL] Installing OpenTTD
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m11nsq51szvkzqnlsb3k7skqzh2781jp-openttd-1.8.0
shrinking /nix/store/m11nsq51szvkzqnlsb3k7skqzh2781jp-openttd-1.8.0/bin/.openttd-wrapped
gzipping man pages under /nix/store/m11nsq51szvkzqnlsb3k7skqzh2781jp-openttd-1.8.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m11nsq51szvkzqnlsb3k7skqzh2781jp-openttd-1.8.0/bin
patching script interpreter paths in /nix/store/m11nsq51szvkzqnlsb3k7skqzh2781jp-openttd-1.8.0
checking for references to /build in /nix/store/m11nsq51szvkzqnlsb3k7skqzh2781jp-openttd-1.8.0...
/nix/store/m11nsq51szvkzqnlsb3k7skqzh2781jp-openttd-1.8.0
```
