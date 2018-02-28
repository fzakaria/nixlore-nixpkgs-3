From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srelay: 0.4.8b6 -> 0.4.8
Date: Wed, 28 Feb 2018 04:25:27 +0000
Message-ID: <36033.c369117558@nixpkgs.nixlore.dev>
In-Reply-To: <36033@nixpkgs.nixlore.dev>
References: <36033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36033#issuecomment-369117558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36033&attempt_id=5e4a8cbe-8bfd-4b34-9281-f185547c97e9)

Partial log (click to expand)
```
gcc init.o readconf.o util.o socks.o relay.o main.o auth-pwd.o get-bind.o -lcrypt  -pthread -o srelay
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0wb5vj0zlgl16yfzs26r11f3r7767w4v-srelay-0.4.8
shrinking /nix/store/0wb5vj0zlgl16yfzs26r11f3r7767w4v-srelay-0.4.8/bin/srelay
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wb5vj0zlgl16yfzs26r11f3r7767w4v-srelay-0.4.8/bin 
patching script interpreter paths in /nix/store/0wb5vj0zlgl16yfzs26r11f3r7767w4v-srelay-0.4.8
checking for references to /tmp/nix-build-srelay-0.4.8.drv-0 in /nix/store/0wb5vj0zlgl16yfzs26r11f3r7767w4v-srelay-0.4.8...
/nix/store/0wb5vj0zlgl16yfzs26r11f3r7767w4v-srelay-0.4.8
```
