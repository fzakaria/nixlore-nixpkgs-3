From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: init at 18.01.00
Date: Tue, 13 Feb 2018 23:10:43 +0000
Message-ID: <34877.c365437390@nixpkgs.nixlore.dev>
In-Reply-To: <34877@nixpkgs.nixlore.dev>
References: <34877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34877#issuecomment-365437390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34877&attempt_id=f38be8af-43fe-429e-b9c2-3ca551e8459f)

Partial log (click to expand)
```
shrinking /nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00/bin/fwts
shrinking /nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00/lib/fwts/libfwts.so.1.0.0
shrinking /nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00/lib/fwts/libfwtsiasl.so.1.0.0
gzipping man pages under /nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00/lib  /nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00/bin
patching script interpreter paths in /nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00
checking for references to /build in /nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00...
/nix/store/0npz92m3app4iznibf7ax1mvdsni5i1v-fwts-18.01.00
```
