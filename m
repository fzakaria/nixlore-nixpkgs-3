From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eztrace: 1.0.6 -> 1.1-7, fix build
Date: Mon, 24 Sep 2018 17:30:17 +0000
Message-ID: <47282.c424058232@nixpkgs.nixlore.dev>
In-Reply-To: <47282@nixpkgs.nixlore.dev>
References: <47282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47282#issuecomment-424058232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47282&attempt_id=dd8643a7-01ab-495d-b326-952b8c0b537a)

Attempted: eztrace

Partial log (click to expand)
```
shrinking /nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7/lib/libotfaux.so.0.0.0
shrinking /nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7/lib/libopen-trace-format.so.1.1.0
shrinking /nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7/lib/liblitl.so.0.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7/lib  /nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7/bin
patching script interpreter paths in /nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7
/nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7/bin/eztrace_cc: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7/bin/eztrace.preload: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7...
/nix/store/fz1ppq82fc3fwlg0p78s7znxiii79r8l-EZTrace-1.1-7
```
