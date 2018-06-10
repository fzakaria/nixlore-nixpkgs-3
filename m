From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: Init at 0.9.1
Date: Sun, 10 Jun 2018 21:47:26 +0000
Message-ID: <41738.c396084493@nixpkgs.nixlore.dev>
In-Reply-To: <41738@nixpkgs.nixlore.dev>
References: <41738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41738#issuecomment-396084493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41738&attempt_id=3c508a40-0a62-4116-8b6e-c263c56dfb6a)

Attempted: tiscamera

Partial log (click to expand)
```
shrinking /nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1/lib/gstreamer-1.0/libgsttcamautofocus.so
shrinking /nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1/lib/gstreamer-1.0/libgsttcambin.so
shrinking /nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1/lib/libtcam-algorithms.so.0.9.1
shrinking /nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1/bin/tcam-ctrl
shrinking /nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1/bin/dfk73udev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1/lib  /nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1/bin
patching script interpreter paths in /nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1
checking for references to /build in /nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1...
/nix/store/jskp2fwvhf745jp03mhw2v672q5pjhnx-tiscamera-0.9.1
```
