From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Sat, 10 Feb 2018 19:48:21 +0000
Message-ID: <34167.c364684447@nixpkgs.nixlore.dev>
In-Reply-To: <34167@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#issuecomment-364684447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34167&attempt_id=6c4f0a5f-3c77-445b-bd2a-c442e1b21b68)

Partial log (click to expand)
```
/build/source
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vq6h7ncm1x6aqgkfy3yn6qsss6hh8p9i-screenkey-0.9
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vq6h7ncm1x6aqgkfy3yn6qsss6hh8p9i-screenkey-0.9/lib  /nix/store/vq6h7ncm1x6aqgkfy3yn6qsss6hh8p9i-screenkey-0.9/bin
patching script interpreter paths in /nix/store/vq6h7ncm1x6aqgkfy3yn6qsss6hh8p9i-screenkey-0.9
checking for references to /build in /nix/store/vq6h7ncm1x6aqgkfy3yn6qsss6hh8p9i-screenkey-0.9...
wrapping `/nix/store/vq6h7ncm1x6aqgkfy3yn6qsss6hh8p9i-screenkey-0.9/bin/screenkey'...
/nix/store/vq6h7ncm1x6aqgkfy3yn6qsss6hh8p9i-screenkey-0.9
```
