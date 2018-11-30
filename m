From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 60.3.0 -> 60.3.2
Date: Fri, 30 Nov 2018 17:14:47 +0000
Message-ID: <51280.c443273497@nixpkgs.nixlore.dev>
In-Reply-To: <51280@nixpkgs.nixlore.dev>
References: <51280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51280#issuecomment-443273497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51280&attempt_id=65b9ff68-58dc-4ba5-864f-6dc34a617885)

Attempted: thunderbird

Partial log (click to expand)
```
rm -f libnspr.a
/build/objdir/_virtualenv/bin/python /build/thunderbird-60.3.2/config/expandlibs_gen.py -o libnspr.a.desc
make[3]: Leaving directory '/build/objdir/config/external/nspr'
make[3]: Entering directory '/build/objdir/config/external/zlib'
libzlib.a.desc
rm -f libzlib.a
/build/objdir/_virtualenv/bin/python /build/thunderbird-60.3.2/config/expandlibs_gen.py -o libzlib.a.desc
make[3]: Leaving directory '/build/objdir/config/external/zlib'
building of '/nix/store/i4zcv5p7kkqqq50866ihjdrz28yp18yv-thunderbird-60.3.2.drv' timed out after 3600 seconds
error: build of '/nix/store/i4zcv5p7kkqqq50866ihjdrz28yp18yv-thunderbird-60.3.2.drv' failed
```
