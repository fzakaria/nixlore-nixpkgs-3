From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gstreamer: 1.12.3 -> 1.13.1
Date: Tue, 20 Mar 2018 12:09:39 +0000
Message-ID: <37437.c374574871@nixpkgs.nixlore.dev>
In-Reply-To: <37437@nixpkgs.nixlore.dev>
References: <37437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37437#issuecomment-374574871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37437&attempt_id=661db9e8-4a99-489b-b581-9bfa31ac76d3)

Attempted: gst_all_1.gstreamer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev
shrinking /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev/bin/.gst-inspect-1.0-wrapped
shrinking /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev/bin/.gst-stats-1.0-wrapped
shrinking /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev/bin/.gst-launch-1.0-wrapped
shrinking /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev/bin/.gst-typefind-1.0-wrapped
gzipping man pages under /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev/lib  /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev/bin
patching script interpreter paths in /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev
checking for references to /tmp/nix-build-gstreamer-1.13.1.drv-0 in /nix/store/r32rfd33kiyala2jlsmcmxx1rhgrc8wv-gstreamer-1.13.1-dev...
```
