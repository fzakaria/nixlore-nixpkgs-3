From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.11.0 -> 2.12.0
Date: Thu, 15 Mar 2018 15:36:52 +0000
Message-ID: <37116.c373419813@nixpkgs.nixlore.dev>
In-Reply-To: <37116@nixpkgs.nixlore.dev>
References: <37116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37116#issuecomment-373419813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37116&attempt_id=d6b7c2e0-5be7-4159-ac67-e707d5d83cdc)

Attempted: skrooge

Partial log (click to expand)
```
shrinking /nix/store/pv7dhnwk34fvdk9gac7vf25lg3fhpbpb-skrooge-2.12.0/lib/qt-5.10/plugins/skg_file.so
shrinking /nix/store/pv7dhnwk34fvdk9gac7vf25lg3fhpbpb-skrooge-2.12.0/lib/qt-5.10/plugins/skrooge_tracker.so
shrinking /nix/store/pv7dhnwk34fvdk9gac7vf25lg3fhpbpb-skrooge-2.12.0/lib/qt-5.10/plugins/skrooge_import_gnc.so
shrinking /nix/store/pv7dhnwk34fvdk9gac7vf25lg3fhpbpb-skrooge-2.12.0/lib/qt-5.10/plugins/skrooge_operation.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pv7dhnwk34fvdk9gac7vf25lg3fhpbpb-skrooge-2.12.0/lib  /nix/store/pv7dhnwk34fvdk9gac7vf25lg3fhpbpb-skrooge-2.12.0/bin 
patching script interpreter paths in /nix/store/pv7dhnwk34fvdk9gac7vf25lg3fhpbpb-skrooge-2.12.0
checking for references to /tmp/nix-build-skrooge-2.12.0.drv-0 in /nix/store/pv7dhnwk34fvdk9gac7vf25lg3fhpbpb-skrooge-2.12.0...
postPatchMkspecs
postPatchMkspecs
```
