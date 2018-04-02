From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icedtea8_web: 1.6.2 -> 1.7.1
Date: Mon, 02 Apr 2018 18:08:04 +0000
Message-ID: <38347.c377997061@nixpkgs.nixlore.dev>
In-Reply-To: <38347@nixpkgs.nixlore.dev>
References: <38347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38347#issuecomment-377997061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38347&attempt_id=ebd7ec28-e8b2-4734-9593-660d28337433)

Attempted: icedtea8_web

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1
shrinking /nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1/lib/IcedTeaPlugin.so
gzipping man pages under /nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1/lib  /nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1/bin
patching script interpreter paths in /nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1
/nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1/bin/javaws: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1/bin/itweb-settings: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1/bin/policyeditor: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/mvka2pidhyfyrqwhm5kai5sacdn6hlvk-icedtea-web-1.7.1...
```
