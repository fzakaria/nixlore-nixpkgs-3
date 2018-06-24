From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [18.03] geary: 0.12.1 -> 0.12.2
Date: Sun, 24 Jun 2018 22:12:08 +0000
Message-ID: <42402.c399791449@nixpkgs.nixlore.dev>
In-Reply-To: <42402@nixpkgs.nixlore.dev>
References: <42402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42402#issuecomment-399791449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42402&attempt_id=ff0d19bb-f08a-4a79-9a7c-08f590dbbe00)

Attempted: gnome3.geary

Partial log (click to expand)
```
Wrapping program /nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2/bin/geary
Wrapping program /nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2/bin/geary-attach
shrinking RPATHs of ELF executables and libraries in /nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2
shrinking /nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2/bin/.geary-wrapped
shrinking /nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2/lib/geary/web-extensions/libgeary-web-process.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2/lib  /nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2/bin
patching script interpreter paths in /nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2
/nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2/bin/.geary-attach-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/jvg0qykbibshcc71whz4mc9gsd402fdl-geary-0.12.2...
```
