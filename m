From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteta: 0.25.3 -> 0.25.4
Date: Thu, 11 Oct 2018 04:35:02 +0000
Message-ID: <48196.c428817731@nixpkgs.nixlore.dev>
In-Reply-To: <48196@nixpkgs.nixlore.dev>
References: <48196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48196#issuecomment-428817731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48196&attempt_id=c173039d-9455-433a-9911-a25862d43338)

Attempted: okteta

Partial log (click to expand)
```
shrinking /nix/store/s4n7kj1lmr8bnzn7xygjf4l8340qarjk-okteta-0.25.4/lib/qt-5.11/plugins/oktetapart.so
shrinking /nix/store/s4n7kj1lmr8bnzn7xygjf4l8340qarjk-okteta-0.25.4/lib/qt-5.11/plugins/designer/oktetawidgets.so
shrinking /nix/store/s4n7kj1lmr8bnzn7xygjf4l8340qarjk-okteta-0.25.4/lib/libkasten3okteta1gui.so.0.3.1
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4n7kj1lmr8bnzn7xygjf4l8340qarjk-okteta-0.25.4/lib  /nix/store/s4n7kj1lmr8bnzn7xygjf4l8340qarjk-okteta-0.25.4/bin
patching script interpreter paths in /nix/store/s4n7kj1lmr8bnzn7xygjf4l8340qarjk-okteta-0.25.4
/nix/store/s4n7kj1lmr8bnzn7xygjf4l8340qarjk-okteta-0.25.4/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s4n7kj1lmr8bnzn7xygjf4l8340qarjk-okteta-0.25.4...
postPatchMkspecs
postPatchMkspecs
```
