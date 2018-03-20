From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gstreamer: 1.12.3 -> 1.13.1
Date: Tue, 20 Mar 2018 12:11:59 +0000
Message-ID: <37437.c374575500@nixpkgs.nixlore.dev>
In-Reply-To: <37437@nixpkgs.nixlore.dev>
References: <37437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37437#issuecomment-374575500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37437&attempt_id=d3c2e171-e4a0-43d9-b3b2-a91852639d78)

Attempted: gst_all_1.gstreamer

Partial log (click to expand)
```
shrinking /nix/store/jbknyk8416kn8inrrqk5dnikh62a0mv1-gstreamer-1.13.1-dev/bin/.gst-typefind-1.0-wrapped
shrinking /nix/store/jbknyk8416kn8inrrqk5dnikh62a0mv1-gstreamer-1.13.1-dev/bin/.gst-stats-1.0-wrapped
shrinking /nix/store/jbknyk8416kn8inrrqk5dnikh62a0mv1-gstreamer-1.13.1-dev/bin/.gst-launch-1.0-wrapped
shrinking /nix/store/jbknyk8416kn8inrrqk5dnikh62a0mv1-gstreamer-1.13.1-dev/bin/.gst-inspect-1.0-wrapped
gzipping man pages under /nix/store/jbknyk8416kn8inrrqk5dnikh62a0mv1-gstreamer-1.13.1-dev/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jbknyk8416kn8inrrqk5dnikh62a0mv1-gstreamer-1.13.1-dev/lib  /nix/store/jbknyk8416kn8inrrqk5dnikh62a0mv1-gstreamer-1.13.1-dev/bin
patching script interpreter paths in /nix/store/jbknyk8416kn8inrrqk5dnikh62a0mv1-gstreamer-1.13.1-dev
checking for references to /build in /nix/store/jbknyk8416kn8inrrqk5dnikh62a0mv1-gstreamer-1.13.1-dev...
/nix/store/f09hxch0cmcbfj3izj62pv217br9rdwv-gstreamer-1.13.1
```
