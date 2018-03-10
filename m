From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.15 -> 5.18
Date: Sat, 10 Mar 2018 01:33:50 +0000
Message-ID: <36716.c371991271@nixpkgs.nixlore.dev>
In-Reply-To: <36716@nixpkgs.nixlore.dev>
References: <36716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36716#issuecomment-371991271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36716&attempt_id=52e80dfc-e597-47fb-b7fb-902d3230772e)

Partial log (click to expand)
```
if [ ! -d "/nix/store/gj9d5yvji9gzd99hcj0dfh1yzpixjqvq-wcslib-5.18/lib/pkgconfig" ] ; then \
     /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -d -m 775 /nix/store/gj9d5yvji9gzd99hcj0dfh1yzpixjqvq-wcslib-5.18/lib/pkgconfig ; \
   fi
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 444 wcslib.pc /nix/store/gj9d5yvji9gzd99hcj0dfh1yzpixjqvq-wcslib-5.18/lib/pkgconfig/wcslib.pc
post-installation fixup
gzipping man pages under /nix/store/gj9d5yvji9gzd99hcj0dfh1yzpixjqvq-wcslib-5.18/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gj9d5yvji9gzd99hcj0dfh1yzpixjqvq-wcslib-5.18/lib  /nix/store/gj9d5yvji9gzd99hcj0dfh1yzpixjqvq-wcslib-5.18/bin
patching script interpreter paths in /nix/store/gj9d5yvji9gzd99hcj0dfh1yzpixjqvq-wcslib-5.18
/nix/store/gj9d5yvji9gzd99hcj0dfh1yzpixjqvq-wcslib-5.18
```
