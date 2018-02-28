From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter-xfixes: 1.2 -> 1.3
Date: Wed, 28 Feb 2018 05:01:34 +0000
Message-ID: <36075.c369122358@nixpkgs.nixlore.dev>
In-Reply-To: <36075@nixpkgs.nixlore.dev>
References: <36075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36075#issuecomment-369122358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36075&attempt_id=17abdaa2-8799-44dc-a594-5a314b487b77)

Partial log (click to expand)
```
cc obj/util.o obj/event.o obj/cursor.o obj/unclutter.o obj/extensions.o -L/nix/store/0fz2hj3k32ylhsa171kkclnwky4bhklk-libX11-1.6.5/lib -L/nix/store/7grfd6fgf3pig1ha7bcr1aprkafrz2p7-libXi-1.7.9/lib -L/nix/store/4gw99cpmy96jicr75igkgjsswdj7z4pb-libXfixes-5.0.2/lib -lX11 -lXi -lXfixes -lev -o "unclutter"
install -Dm 0755 "unclutter" "/nix/store/52gj1mqw5p6380rw911m61mziqnjk6jd-unclutter-xfixes-1.3/usr/bin/unclutter"
install -Dm 0644 man/unclutter-xfixes.1 "/nix/store/52gj1mqw5p6380rw911m61mziqnjk6jd-unclutter-xfixes-1.3/usr/share/man/man1/unclutter.1"
post-installation fixup
moving /nix/store/52gj1mqw5p6380rw911m61mziqnjk6jd-unclutter-xfixes-1.3/man to /nix/store/52gj1mqw5p6380rw911m61mziqnjk6jd-unclutter-xfixes-1.3/share/man
gzipping man pages under /nix/store/52gj1mqw5p6380rw911m61mziqnjk6jd-unclutter-xfixes-1.3/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/52gj1mqw5p6380rw911m61mziqnjk6jd-unclutter-xfixes-1.3/bin
patching script interpreter paths in /nix/store/52gj1mqw5p6380rw911m61mziqnjk6jd-unclutter-xfixes-1.3
/nix/store/52gj1mqw5p6380rw911m61mziqnjk6jd-unclutter-xfixes-1.3
```
