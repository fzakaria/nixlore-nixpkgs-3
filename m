From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgnurl: 7.54.1 -> 7.61.1.
Date: Tue, 23 Oct 2018 20:18:50 +0000
Message-ID: <48792.c432403568@nixpkgs.nixlore.dev>
In-Reply-To: <48792@nixpkgs.nixlore.dev>
References: <48792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48792#issuecomment-432403568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48792&attempt_id=da1b3004-0e8a-45af-8aee-a2f256855675)

Attempted: libgnurl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1
shrinking /nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1/bin/gnurl
shrinking /nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1/lib/libgnurl.so.4.5.0
gzipping man pages under /nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1/lib  /nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1/bin
patching script interpreter paths in /nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1
/nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1/bin/gnurl-config: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1...
/nix/store/zb31lq3nqqy5sp9q8siwnw19h1m6c12s-libgnurl-7.61.1
```
