From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 52.9.1 -> 60.0
Date: Sat, 11 Aug 2018 14:53:46 +0000
Message-ID: <44603.c412280202@nixpkgs.nixlore.dev>
In-Reply-To: <44603@nixpkgs.nixlore.dev>
References: <44603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44603#issuecomment-412280202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44603&attempt_id=f0245bea-ceea-4018-807d-9abccb18dec9)

Attempted: thunderbird

The following builds were skipped because they don't evaluate on aarch64-linux: thunderbird-bin

Partial log (click to expand)
```
libtoolkit_components_terminator.a.desc
rm -f libtoolkit_components_terminator.a
make[3]: Leaving directory '/build/objdir/toolkit/components/thumbnails'
libtoolkit_system_unixproxy.a.desc
rm -f libtoolkit_system_unixproxy.a
/build/objdir/_virtualenv/bin/python /build/thunderbird-60.0/config/expandlibs_gen.py -o libtoolkit_components_terminator.a.desc nsTerminator.o
/build/objdir/_virtualenv/bin/python /build/thunderbird-60.0/config/expandlibs_gen.py -o libtoolkit_system_unixproxy.a.desc nsUnixSystemProxySettings.o
make[3]: Leaving directory '/build/objdir/toolkit/profile'
building of '/nix/store/0fmqdgnkl159vhqn2a98x5wfymf3ycs1-thunderbird-60.0.drv' timed out after 3600 seconds
error: build of '/nix/store/0fmqdgnkl159vhqn2a98x5wfymf3ycs1-thunderbird-60.0.drv' failed
```
