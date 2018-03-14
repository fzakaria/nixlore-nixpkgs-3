From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.14.7 -> 5.14.9
Date: Wed, 14 Mar 2018 21:26:11 +0000
Message-ID: <37021.c373180310@nixpkgs.nixlore.dev>
In-Reply-To: <37021@nixpkgs.nixlore.dev>
References: <37021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37021#issuecomment-373180310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37021&attempt_id=93795cf6-eecd-44d5-9857-f66d6f2f95af)

Attempted: insomnia

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5pw045b91pq83nph1x95pqqfd3fbjpi1-insomnia-5.14.9
shrinking /nix/store/5pw045b91pq83nph1x95pqqfd3fbjpi1-insomnia-5.14.9/share/insomnia/insomnia
shrinking /nix/store/5pw045b91pq83nph1x95pqqfd3fbjpi1-insomnia-5.14.9/lib/libffmpeg.so
shrinking /nix/store/5pw045b91pq83nph1x95pqqfd3fbjpi1-insomnia-5.14.9/lib/libnode.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5pw045b91pq83nph1x95pqqfd3fbjpi1-insomnia-5.14.9/lib  /nix/store/5pw045b91pq83nph1x95pqqfd3fbjpi1-insomnia-5.14.9/bin 
patching script interpreter paths in /nix/store/5pw045b91pq83nph1x95pqqfd3fbjpi1-insomnia-5.14.9
checking for references to /tmp/nix-build-insomnia-5.14.9.drv-0 in /nix/store/5pw045b91pq83nph1x95pqqfd3fbjpi1-insomnia-5.14.9...
/nix/store/5pw045b91pq83nph1x95pqqfd3fbjpi1-insomnia-5.14.9
```
