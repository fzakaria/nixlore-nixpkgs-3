From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-tools: 2.10.1 -> 2.10.2
Date: Tue, 27 Feb 2018 06:35:28 +0000
Message-ID: <35830.c368762996@nixpkgs.nixlore.dev>
In-Reply-To: <35830@nixpkgs.nixlore.dev>
References: <35830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35830#issuecomment-368762996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35830&attempt_id=6eb4bf2d-b148-4a77-831f-b8cb75eec4a9)

Partial log (click to expand)
```
shrinking /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2/bin/lttng-relayd
shrinking /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2/bin/lttng-crash
shrinking /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2/bin/lttng
shrinking /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2/lib/lttng/libexec/lttng-consumerd
shrinking /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2/lib/liblttng-ctl.so.0.0.0
gzipping man pages under /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2/lib  /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2/bin
patching script interpreter paths in /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2
checking for references to /build in /nix/store/07sbr9s4mbplb0fr2gz3y2f14lsw9a29-lttng-tools-2.10.2...
```
