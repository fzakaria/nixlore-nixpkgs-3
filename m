From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vapoursynth updates
Date: Mon, 03 Sep 2018 21:51:03 +0000
Message-ID: <45982.c418197246@nixpkgs.nixlore.dev>
In-Reply-To: <45982@nixpkgs.nixlore.dev>
References: <45982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45982#issuecomment-418197246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45982&attempt_id=2d089b22-07d8-4d4e-85aa-afda4edde977)

Attempted: vapoursynth, vapoursynth-mvtools

Partial log (click to expand)
```
shrinking /nix/store/81h73ndypd8cc7w2pz512g11wa7x7ick-vapoursynth-R44/lib/vapoursynth/libmiscfilters.so
shrinking /nix/store/81h73ndypd8cc7w2pz512g11wa7x7ick-vapoursynth-R44/lib/vapoursynth/libimwri.so
shrinking /nix/store/81h73ndypd8cc7w2pz512g11wa7x7ick-vapoursynth-R44/lib/libvapoursynth-script.so.0.0.0
shrinking /nix/store/81h73ndypd8cc7w2pz512g11wa7x7ick-vapoursynth-R44/bin/vspipe
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/81h73ndypd8cc7w2pz512g11wa7x7ick-vapoursynth-R44/lib  /nix/store/81h73ndypd8cc7w2pz512g11wa7x7ick-vapoursynth-R44/bin
patching script interpreter paths in /nix/store/81h73ndypd8cc7w2pz512g11wa7x7ick-vapoursynth-R44
checking for references to /build in /nix/store/81h73ndypd8cc7w2pz512g11wa7x7ick-vapoursynth-R44...
/nix/store/81h73ndypd8cc7w2pz512g11wa7x7ick-vapoursynth-R44
/nix/store/6x9m2fvmdv5kzxwlspn8ygqlyyrdhv2d-vapoursynth-mvtools-20
```
