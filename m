From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.6.3 -> 2.12.6.6
Date: Thu, 08 Mar 2018 15:39:23 +0000
Message-ID: <36483.c371524890@nixpkgs.nixlore.dev>
In-Reply-To: <36483@nixpkgs.nixlore.dev>
References: <36483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36483#issuecomment-371524890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36483&attempt_id=95b2c755-c45c-4fa1-b656-7a4e523dd64c)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6
shrinking /nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6/lib/libcustcalc.so.2.12.6.6
shrinking /nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6/lib/libcalc.so.2.12.6.6
shrinking /nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6/bin/.calc-wrapped
gzipping man pages under /nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6/lib  /nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6/bin
patching script interpreter paths in /nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6
checking for references to /build in /nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6...
/nix/store/61jipfzy35ma26g62szfwyj9sgs0hjvc-calc-2.12.6.6
```
